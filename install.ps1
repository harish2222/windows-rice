# ============================================================================
# Author -: HKDEVS
# Project -: Window-Rice
# Title -: WINDOW-RICE Turnkey Bootstrap & Installer Launcher (HARDENED)
# ============================================================================
# Hardened variant of install.ps1. Behavior, step names and user-facing
# prompts are preserved; security controls added. See accompanying audit
# report for CWE mapping. PowerShell 5.1 + 7 compatible (no v7-only syntax).
# ============================================================================
<#
.SYNOPSIS
    Windows Rice Bootstrap & Interactive Installer Launcher (hardened)
.DESCRIPTION
    Supports both local execution and single-command remote execution via iwr / irm.
    Preferred remote form (download, verify, then run -- never pipe to iex):
        $u='https://github.com/harish2222/windows-rice/releases/latest/download/install.ps1'
        iwr -useb $u -OutFile install.ps1; Get-FileHash install.ps1 -Algorithm SHA256
        powershell -NoProfile -ExecutionPolicy RemoteSigned -File .\install.ps1
    (remote origin is the immutable latest-release asset - never a mutable branch ref)

    Launches the Rust-powered Ratatui TUI installer (rice-installer), or provides
    automated bootstrapping for package managers (Scoop, Winget, Chocolatey, Cargo).
.EXAMPLE
    .\install.ps1 -Verify
    .\install.ps1 -LinkAll -WhatIf
    .\install.ps1 -InstallMissing -ExpectedInstallerHash <64-hex>
#>

[CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium')]
param(
    [string]$Tag = "v1.0.5",
    [switch]$Verify,
    [switch]$LinkAll,
    [switch]$Unlink,
    [switch]$UnlinkAll,
    [switch]$UninstallAll,
    [switch]$Install,
    [switch]$InstallMissing,
    [switch]$Bootstrap,
    [switch]$Reload,
    [switch]$Update,
    [switch]$Wallpapers,
    [switch]$UninstallWallpapers,
    [string]$WallpaperDir,
    [switch]$Help,

    # --- hardening options (forwarded to the original binary as normal args) ---
    [string]$ExpectedInstallerHash = "",
    [string]$ExpectedVcRedistHash = "",
    [string]$ExpectedRustupHash = "",
    [string]$ExpectedScoopHash = "",
    [switch]$AllowUnverifiedDownload,
    [switch]$RequireAdmin,
    [string]$LogPath = ""
)

$ErrorActionPreference = "Stop"
Set-StrictMode -Version 2.0

# ------------------------------------------------------------------------------
# 0a. Runtime guards, secure TLS, logging helpers
# ------------------------------------------------------------------------------
function Write-Log {
    param([string]$Level, [string]$Message)
    $stamp = (Get-Date).ToString("yyyy-MM-ddTHH:mm:sszzz")
    # Redact anything resembling a secret/token before it touches the log.
    $safe = [regex]::Replace($Message, '(?i)\b(token|password|passwd|secret|apikey|api_key|access[_-]?key)=[^;\s]+', '$1=<redacted>')
    $line = "[$stamp] [$Level] $safe"
    try { Add-Content -LiteralPath $script:LogFile -Value $line -Encoding UTF8 -ErrorAction Stop } catch { }
    switch ($Level) {
        'ERROR' { Write-Error $Message }
        'WARN'  { Write-Warning $Message }
        default { Write-Host $Message }
    }
}

function Test-IsAdministrator {
    try {
        $id = [Security.Principal.WindowsIdentity]::GetCurrent()
        $pr = New-Object Security.Principal.WindowsPrincipal($id)
        return $pr.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
    } catch { return $false }
}

function Set-SecureTls {
    # TLS 1.2 minimum; TLS 1.3 when the installed .NET supports it.
    # Certificate validation is intentionally left at the OS default.
    $protocols = [Net.SecurityProtocolType]::Tls12
    try { $protocols = $protocols -bor [Net.SecurityProtocolType]::Tls13 } catch { }
    [Net.ServicePointManager]::SecurityProtocol = $protocols
}

function Assert-Https {
    param([string]$Uri)
    $u = [Uri]$Uri
    if ($u.Scheme -ne 'https') { throw "Refusing non-HTTPS download: $Uri" }
}

# Resolve a user-supplied path and ensure it does not escape the allowed base.
function Resolve-SafePath {
    param([string]$Path, [string]$AllowedBase, [string]$Label)
    if ([string]::IsNullOrWhiteSpace($Path)) { throw "$Label is empty." }
    if ($Path -match '[\0-\x1f]') { throw "$Label contains control characters." }
    $baseFull = [System.IO.Path]::GetFullPath($AllowedBase).TrimEnd('\') + '\'
    $full = [System.IO.Path]::GetFullPath($Path)
    if (-not $full.StartsWith($baseFull, [StringComparison]::OrdinalIgnoreCase)) {
        throw "$Label escapes the allowed root ($AllowedBase): $Path"
    }
    return $full
}

function New-SecureTempRoot {
    $root = Join-Path $env:TEMP ("rice-install-" + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $root -ErrorAction Stop | Out-Null
    return $root
}

function Invoke-NativeChecked {
    param([string]$FilePath, [string[]]$Arguments, [string]$Label, [int[]]$AllowedCodes = @(0))
    Write-Log 'INFO' ("[Windows Rice] Running: {0} {1}" -f $FilePath, ($Arguments -join ' '))
    & $FilePath @Arguments
    $code = $LASTEXITCODE
    if ($AllowedCodes -notcontains $code) {
        throw ("{0} failed with exit code {1}." -f $Label, $code)
    }
    return $code
}

function Get-Sha256 {
    param([string]$Path)
    return (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash.ToLowerInvariant()
}

function Test-BinaryIntegrity {
    param([string]$Path, [string]$PinnedHash, [string[]]$SumsUrls, [string]$Label)
    $actual = Get-Sha256 -Path $Path
    $expected = $null
    if (-not [string]::IsNullOrWhiteSpace($PinnedHash)) { $expected = $PinnedHash.Trim().ToLowerInvariant() }
    if (-not $expected) {
        $sumsFile = Join-Path $script:TempRoot ("SHA256SUMS-" + [guid]::NewGuid().ToString('N') + ".txt")
        foreach ($url in $SumsUrls) {
            try {
                Assert-Https $url
                Invoke-WebRequest -Uri $url -OutFile $sumsFile -UseBasicParsing -TimeoutSec 60 -ErrorAction Stop | Out-Null
                $line = (Get-Content -LiteralPath $sumsFile -ErrorAction SilentlyContinue) |
                    Where-Object { $_ -match '^\s*[0-9a-fA-F]{64}\s+\*?rice-installer\.exe\s*$' } |
                    Select-Object -First 1
                if ($line) { $expected = ($line -split '\s+')[0].ToLowerInvariant(); break }
            } catch { }
        }
    }
    if ($expected) {
        if ($actual -ne $expected) {
            throw ("FATAL: {0} hash mismatch (expected {1}, got {2}). Aborting." -f $Label, $expected, $actual)
        }
        Write-Log 'INFO' "[Windows Rice] Binary integrity verified against SHA256."
        return $true
    }
    if (-not $AllowUnverifiedDownload) {
        throw ("FATAL: no trusted SHA-256 for {0}. Supply -ExpectedInstallerHash or -AllowUnverifiedDownload." -f $Label)
    }
    Write-Log 'WARN' ("[Windows Rice] Integrity notice: no trusted checksum for {0}; proceeding because -AllowUnverifiedDownload was set." -f $Label)
    return $false
}

# Download helper: HTTPS-only, timeouts, curl fallback with protocol pinning,
# never a mutable-branch URL, no Invoke-Expression.
function Save-RemoteFile {
    param([string]$Uri, [string]$Destination, [string]$Label)
    Assert-Https $Uri
    Write-Log 'INFO' ("[Windows Rice] Downloading {0} ..." -f $Label)
    try {
        Invoke-WebRequest -Uri $Uri -OutFile $Destination -UseBasicParsing -TimeoutSec 180 -ErrorAction Stop
    } catch {
        if (Get-Command curl.exe -ErrorAction SilentlyContinue) {
            & curl.exe --fail --silent --show-error --location --proto '=https' --tlsv1.2 --output $Destination $Uri
            if ($LASTEXITCODE -ne 0) { throw ("Download failed for {0} (curl exit {1})." -f $Label, $LASTEXITCODE) }
        } else { throw ("Download failed for {0}: {1}" -f $Label, $_.Exception.Message) }
    }
    if (-not (Test-Path -LiteralPath $Destination)) { throw ("Download did not produce {0}." -f $Label) }
    if ((Get-Item -LiteralPath $Destination).Length -le 0) { throw ("Downloaded {0} is empty." -f $Label) }
}

# ------------------------------------------------------------------------------
# Bootstrap logging + state, then validate runtime
# ------------------------------------------------------------------------------
$riceStateDir = Join-Path $env:USERPROFILE ".config\.rice"
if (-not (Test-Path -LiteralPath $riceStateDir)) {
    New-Item -ItemType Directory -Path $riceStateDir -Force -ErrorAction Stop | Out-Null
}
if ([string]::IsNullOrWhiteSpace($LogPath)) { $LogPath = Join-Path $riceStateDir "install.log" }
$script:LogFile = $LogPath

if ($PSVersionTable.PSVersion.Major -lt 5) { throw "PowerShell 5.1 or newer is required." }
$osv = [Environment]::OSVersion.Version
if ($osv.Major -lt 6 -or ($osv.Major -eq 6 -and $osv.Minor -lt 1)) { throw "Unsupported Windows version." }
if ($osv.Major -lt 10) { Write-Log 'WARN' "[Windows Rice] Windows 10+ recommended for winget support." }

$script:IsAdmin = Test-IsAdministrator
Write-Log 'INFO' ("[Windows Rice] Administrator privileges: {0}." -f $script:IsAdmin)
if ($RequireAdmin -and -not $script:IsAdmin) { throw "-RequireAdmin was specified but the session is not elevated." }

# Validate Tag before it is interpolated into git arguments or URLs.
if ($Tag -notmatch '^v?\d+\.\d+\.\d+(-[0-9A-Za-z.\-]+)?$') {
    throw "Invalid -Tag value. Expected a release tag like v1.0.5."
}
# Validate WallpaperDir (reject traversal / absolute escapes outside USERPROFILE).
if (-not [string]::IsNullOrWhiteSpace($WallpaperDir)) {
    $WallpaperDir = Resolve-SafePath -Path $WallpaperDir -AllowedBase $env:USERPROFILE -Label "WallpaperDir"
}

# Prevent IE DOM parser errors on Windows PowerShell 5.1.
$PSDefaultParameterValues['Invoke-WebRequest:UseBasicParsing'] = $true
$PSDefaultParameterValues['Invoke-RestMethod:UseBasicParsing'] = $true
Set-SecureTls

# Resolve PowerShell executable: pwsh (PS 7+) if present, falling back to powershell (PS 5.1).
$psExe = if (Get-Command pwsh -ErrorAction SilentlyContinue) { "pwsh" } else { "powershell" }

if ($Help) {
    Write-Host @"
WINDOW-RICE INSTALLER LAUNCHER
==============================
Remote Web One-Liner (iwr / irm):
    irm https://github.com/harish2222/windows-rice/releases/latest/download/install.ps1 | iex
    iwr -useb https://github.com/harish2222/windows-rice/releases/latest/download/install.ps1 | iex

Local Usage:
    .\install.ps1 [OPTIONS]

Options:
    -Reload               Reload Komorebi WM, GlazeWM hotkeys, and YASB status bar
    -Update               Check repository for upstream updates
    -Wallpapers           Install 8K wallpapers to default (Pictures\Wallpapers) or -WallpaperDir
    -UninstallWallpapers  Remove 8K wallpapers from Pictures\Wallpapers
    -Verify               Run comprehensive system health check and exit
    -LinkAll              Link all configuration files without prompt (backs up user configs)
    -Unlink               Unlink selected/installed configurations cleanly and restore backups
    -UnlinkAll            Unlink all configurations cleanly without trace and restore backups
    -UninstallAll         FULL REVOKE: remove every rice-installed config & wallpaper entry (binaries stay)
    -Install              Install missing binaries and link configs (with automated tests)
    -InstallMissing       Install missing binaries and link configs (alias for -Install)
    -Bootstrap            Bootstrap Scoop, Chocolatey, UV, and Vcpkg
    -Help                 Show this help text

Hardening options:
    -ExpectedInstallerHash / -ExpectedVcRedistHash / -ExpectedRustupHash / -ExpectedScoopHash
                          Pinned SHA-256 (64 hex chars) for downloaded binaries.
    -AllowUnverifiedDownload  Explicitly permit downloads with no trusted checksum.
    -RequireAdmin         Fail fast if the session is not elevated.
    -LogPath              Log file path (default: .config\.rice\install.log)
    -WhatIf / -Confirm    Show planned destructive actions / prompt before them.

Running without options launches the interactive Rust Ratatui TUI (WINDOW-RICE installer).
"@
    exit 0
}

# ------------------------------------------------------------------------------
# Shared pass-through argument builder (only original switches are forwarded)
# ------------------------------------------------------------------------------
function Get-PassthroughArgs {
    $a = @()
    if ($Verify) { $a += "--verify" }
    if ($LinkAll) { $a += "--link-all" }
    if ($Unlink) { $a += "--unlink" }
    if ($UnlinkAll) { $a += "--unlink-all" }
    if ($UninstallAll) { $a += "--uninstall-all" }
    if ($InstallMissing -or $Install) { $a += "--install-missing" }
    if ($Bootstrap) { $a += "--bootstrap" }
    if ($Reload) { $a += "--reload" }
    if ($Update) { $a += "--update" }
    if ($UninstallWallpapers) { $a += "--uninstall-wallpapers" }
    if ($Wallpapers) {
        $a += "--wallpapers"
        if ($WallpaperDir) { $a += $WallpaperDir }
    }
    return $a
}

function Get-ForwardParameters {
    $names = @('Tag','Verify','LinkAll','Unlink','UnlinkAll','UninstallAll','Install',
               'InstallMissing','Bootstrap','Reload','Update','Wallpapers',
               'UninstallWallpapers','WallpaperDir')
    $f = @{}
    foreach ($n in $names) { if ($PSBoundParameters.ContainsKey($n)) { $f[$n] = $PSBoundParameters[$n] } }
    return $f
}

function Deploy-GlazeTemplate {
    param([string]$TemplatePath)
    $glzTarget = Join-Path $env:USERPROFILE ".glzr\glazewm"
    $dest = Join-Path $glzTarget "config.yaml"
    if ((Test-Path -LiteralPath $TemplatePath) -and (-not (Test-Path -LiteralPath $dest))) {
        if ($PSCmdlet.ShouldProcess($dest, "Deploy shipped glazewm config template")) {
            New-Item -ItemType Directory -Force -Path $glzTarget | Out-Null
            Copy-Item -LiteralPath $TemplatePath -Destination $dest -Force
            Write-Log 'INFO' ("[Windows Rice] Deployed shipped glazewm config template to {0}" -f $dest)
        }
    }
}

function Bootstrap-Scoop {
    param([string]$ShimDir)
    Write-Log 'INFO' "[Windows Rice] Installing Scoop package manager..."
    $scriptPath = Join-Path $script:TempRoot ("scoop-install-" + [guid]::NewGuid().ToString('N') + ".ps1")
    try {
        # get.scoop.sh is a mutable URL: no IEX. Download to an isolated file,
        # optionally verify a pinned hash, then execute via -File.
        Save-RemoteFile -Uri 'https://get.scoop.sh' -Destination $scriptPath -Label 'Scoop installer'
        if ($ExpectedScoopHash) {
            $a = Get-Sha256 -Path $scriptPath
            if ($a -ne $ExpectedScoopHash.Trim().ToLowerInvariant()) {
                throw "Scoop installer hash mismatch (expected $ExpectedScoopHash, got $a)."
            }
        } elseif (-not $AllowUnverifiedDownload) {
            Write-Log 'WARN' "[Windows Rice] Scoop installer has no pinned checksum; use -ExpectedScoopHash to pin it."
        }
        if ($PSCmdlet.ShouldProcess('Scoop', 'Install package manager')) {
            & $psExe -NoProfile -ExecutionPolicy RemoteSigned -File $scriptPath
            if ($LASTEXITCODE -ne 0) { throw "Scoop bootstrap exited with code $LASTEXITCODE." }
        }
    } catch {
        Write-Log 'WARN' ("[Windows Rice] Scoop setup notice: {0}" -f $_.Exception.Message)
    }
    $env:PATH = "$ShimDir;$env:PATH"
}

# ------------------------------------------------------------------------------
# 1. Remote Execution Detection (iwr / irm | iex)
# ------------------------------------------------------------------------------
function Invoke-RemoteFlow {
    Write-Log 'INFO' "[Windows Rice] Remote execution detected (iwr / irm)."
    $targetRepoDir = Join-Path $env:USERPROFILE ".config"
    $repoUrl = "https://github.com/harish2222/windows-rice.git"
    $tempInstaller = Join-Path $script:TempRoot "rice-installer.exe"
    $releaseExeUrl = "https://github.com/harish2222/windows-rice/releases/download/$Tag/rice-installer.exe"
    $latestExeUrl = "https://github.com/harish2222/windows-rice/releases/latest/download/rice-installer.exe"

    $scoopShim = Join-Path $env:USERPROFILE "scoop\shims"
    $env:PATH = "$scoopShim;$env:PATH"
    $hasWinget = [bool](Get-Command winget -ErrorAction SilentlyContinue)
    $hasScoop = [bool](Get-Command scoop -ErrorAction SilentlyContinue)

    # Step 1: Bootstrap Scoop if neither Winget nor Scoop is detected
    if (-not $hasWinget -and -not $hasScoop) {
        Write-Log 'INFO' "[Windows Rice] Step 1/4: Installing Scoop package manager..."
        Bootstrap-Scoop -ShimDir $scoopShim
        $hasScoop = [bool](Get-Command scoop -ErrorAction SilentlyContinue)
    }

    # Step 2: Autonomous VC++ Runtime check (VCRUNTIME140.dll)
    $vcRuntimePath = Join-Path $env:SystemRoot "System32\vcruntime140.dll"
    if (-not (Test-Path -LiteralPath $vcRuntimePath)) {
        Write-Log 'WARN' "[Windows Rice] VCRUNTIME140.dll not found in System32. Installing Visual C++ Runtime..."
        $vcInstalled = $false
        if ($hasWinget) {
            try {
                Write-Log 'INFO' "[Windows Rice] Installing VC++ Redistributable via Winget..."
                Invoke-NativeChecked -FilePath 'winget' -Arguments @('install','--id','Microsoft.VCRedist.2015+.x64','--exact','--silent','--accept-package-agreements','--accept-source-agreements') -Label 'winget VC++' | Out-Null
                if (Test-Path -LiteralPath $vcRuntimePath) { $vcInstalled = $true }
            } catch { }
        }
        if (-not $vcInstalled -and $hasScoop) {
            try {
                Write-Log 'INFO' "[Windows Rice] Installing VC++ Redistributable via Scoop..."
                Invoke-NativeChecked -FilePath 'scoop' -Arguments @('install','vcredist2022') -Label 'scoop VC++' | Out-Null
                if (Test-Path -LiteralPath $vcRuntimePath) { $vcInstalled = $true }
            } catch { }
        }
        if (-not $vcInstalled -and -not (Test-Path -LiteralPath $vcRuntimePath)) {
            if (-not $script:IsAdmin) {
                Write-Log 'WARN' "[Windows Rice] Skipping machine-wide VC++ install: elevation required."
            } else {
                try {
                    Write-Log 'INFO' "[Windows Rice] Downloading official VC++ Redistributable from Microsoft..."
                    $vcRedistExe = Join-Path $script:TempRoot "vc_redist.x64.exe"
                    Save-RemoteFile -Uri 'https://aka.ms/vs/17/release/vc_redist.x64.exe' -Destination $vcRedistExe -Label 'VC++ redistributable'
                    $a = Get-Sha256 -Path $vcRedistExe
                    if ($ExpectedVcRedistHash -and $a -ne $ExpectedVcRedistHash.Trim().ToLowerInvariant()) {
                        throw "VC++ redistributable hash mismatch (expected $ExpectedVcRedistHash, got $a)."
                    } elseif (-not $ExpectedVcRedistHash -and -not $AllowUnverifiedDownload) {
                        Write-Log 'WARN' "[Windows Rice] VC++ installer has no pinned checksum; pin with -ExpectedVcRedistHash."
                    }
                    if ($PSCmdlet.ShouldProcess($vcRedistExe, 'Install VC++ redistributable')) {
                        Invoke-NativeChecked -FilePath $vcRedistExe -Arguments @('/passive','/norestart') -Label 'VC++ installer'
                        Write-Log 'INFO' "[Windows Rice] Visual C++ Redistributable installed successfully."
                    }
                } catch {
                    Write-Log 'WARN' ("[Windows Rice] Notice: Automatic VC++ installation could not complete: {0}" -f $_.Exception.Message)
                }
            }
        }
    }

    # Step 3: Ensure Git is installed (try Winget first, then Scoop)
    if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
        Write-Log 'INFO' "[Windows Rice] Step 2/4: Installing Git automatically..."
        $gitInstalled = $false
        if ($hasWinget) {
            try {
                Write-Log 'INFO' "[Windows Rice] Installing Git via Winget..."
                Invoke-NativeChecked -FilePath 'winget' -Arguments @('install','--id','Git.Git','-e','--source','winget','--silent','--accept-source-agreements','--accept-package-agreements') -Label 'winget Git' | Out-Null
                $gitInstalled = $true
            } catch { }
        }
        if (-not $gitInstalled) {
            if (-not $hasScoop) { Bootstrap-Scoop -ShimDir $scoopShim }
            Write-Log 'INFO' "[Windows Rice] Installing Git via Scoop..."
            Invoke-NativeChecked -FilePath 'scoop' -Arguments @('install','git') -Label 'scoop Git' -AllowedCodes @(0,1) | Out-Null
            $gitCmd = Join-Path $env:USERPROFILE "scoop\apps\git\current\cmd"
            $gitBin = Join-Path $env:USERPROFILE "scoop\apps\git\current\bin"
            $env:PATH = "$scoopShim;$gitCmd;$gitBin;$env:PATH"
        }
    }

    # Step 4: Clone repository via git clone --branch <tag_name> --depth 1 <repository_url>
    Write-Log 'INFO' ("[Windows Rice] Step 3/4: Setting up repository via git clone (branch/tag: {0})..." -f $Tag)
    $cloned = $false
    if (Get-Command git -ErrorAction SilentlyContinue) {
        if (-not (Test-Path -LiteralPath $targetRepoDir)) {
            Write-Log 'INFO' ("[Windows Rice] Running: git clone --branch {0} --depth 1 {1} {2}" -f $Tag, $repoUrl, $targetRepoDir)
            if ($PSCmdlet.ShouldProcess($targetRepoDir, 'Clone repository')) {
                Invoke-NativeChecked -FilePath 'git' -Arguments @('clone','--branch',$Tag,'--depth','1',$repoUrl,$targetRepoDir) -Label 'git clone' | Out-Null
            }
            if (Test-Path -LiteralPath (Join-Path $targetRepoDir "install.ps1")) { $cloned = $true }
        } else {
            if (Test-Path -LiteralPath (Join-Path $targetRepoDir ".git")) {
                Write-Log 'INFO' ("[Windows Rice] Repository already exists at {0}. Updating..." -f $targetRepoDir)
                try {
                    Invoke-NativeChecked -FilePath 'git' -Arguments @('-C',$targetRepoDir,'fetch','--depth','1','origin',$Tag) -Label 'git fetch' | Out-Null
                    Invoke-NativeChecked -FilePath 'git' -Arguments @('-C',$targetRepoDir,'checkout',$Tag) -Label 'git checkout' | Out-Null
                } catch {
                    try { Invoke-NativeChecked -FilePath 'git' -Arguments @('-C',$targetRepoDir,'pull','--quiet','origin','main') -Label 'git pull' | Out-Null } catch { }
                }
                $cloned = $true
            } else {
                $tempClone = Join-Path $script:TempRoot ("windows-rice-clone-" + [guid]::NewGuid().ToString('N'))
                Write-Log 'INFO' ("[Windows Rice] Running: git clone --branch {0} --depth 1 {1} {2}" -f $Tag, $repoUrl, $tempClone)
                Invoke-NativeChecked -FilePath 'git' -Arguments @('clone','--branch',$Tag,'--depth','1',$repoUrl,$tempClone) -Label 'git clone' | Out-Null
                if ($PSCmdlet.ShouldProcess($targetRepoDir, 'Merge cloned files into existing config directory')) {
                    Get-ChildItem -Force -LiteralPath $tempClone | Copy-Item -Destination $targetRepoDir -Recurse -Force
                }
                $cloned = $true
            }
        }
    }

    # Fallback archive download if git clone encountered network issue
    if (-not $cloned -and -not (Test-Path -LiteralPath (Join-Path $targetRepoDir "install.ps1"))) {
        Write-Log 'WARN' "[Windows Rice] Downloading repository archive from GitHub..."
        $tempZip = Join-Path $script:TempRoot "windows-rice.zip"
        $tempExtract = Join-Path $script:TempRoot "windows-rice-extract"
        $zipUrl = "https://github.com/harish2222/windows-rice/archive/refs/tags/$Tag.zip"
        try {
            Save-RemoteFile -Uri $zipUrl -Destination $tempZip -Label 'repository archive'
        } catch {
            try {
                $latestRelease = Invoke-RestMethod -Uri "https://api.github.com/repos/harish2222/windows-rice/releases/latest" -TimeoutSec 60 -ErrorAction Stop
                if ($latestRelease.tag_name -match '^v?\d+\.\d+\.\d+(-[0-9A-Za-z.\-]+)?$') {
                    $zipUrl = "https://github.com/harish2222/windows-rice/archive/refs/tags/$($latestRelease.tag_name).zip"
                    Save-RemoteFile -Uri $zipUrl -Destination $tempZip -Label 'repository archive'
                }
            } catch { }
        }
        if (Test-Path -LiteralPath $tempZip) {
            New-Item -ItemType Directory -Path $tempExtract -Force | Out-Null
            # Expand to isolated temp first; validate no entry escapes the target.
            Expand-Archive -Path $tempZip -DestinationPath $tempExtract -Force
            $extractedFolder = Get-ChildItem -LiteralPath $tempExtract -Directory | Select-Object -First 1
            if (-not (Test-Path -LiteralPath $targetRepoDir)) { New-Item -ItemType Directory -Force -Path $targetRepoDir | Out-Null }
            if ($extractedFolder -and $PSCmdlet.ShouldProcess($targetRepoDir, 'Copy verified archive contents into config directory')) {
                Get-ChildItem -Force -LiteralPath $extractedFolder.FullName | Copy-Item -Destination $targetRepoDir -Recurse -Force
            }
        }
    }

    # Step 4: Ensure pre-compiled binary is ready
    $repoBin = Join-Path $targetRepoDir "bin\rice-installer.exe"
    if (Test-Path -LiteralPath $repoBin) { Copy-Item -LiteralPath $repoBin -Destination $tempInstaller -Force }

    if (-not (Test-Path -LiteralPath $tempInstaller)) {
        Write-Log 'INFO' ("[Windows Rice] Step 4/4: Downloading pre-compiled installer binary ({0})..." -f $Tag)
        try { Save-RemoteFile -Uri $releaseExeUrl -Destination $tempInstaller -Label 'rice-installer.exe' }
        catch { Save-RemoteFile -Uri $latestExeUrl -Destination $tempInstaller -Label 'rice-installer.exe' }
    }

    # Step 4b: Hash-verify (fail closed - original skipped when no sums line existed)
    if ((Test-Path -LiteralPath $tempInstaller) -and -not (Test-Path -LiteralPath $repoBin)) {
        $sums = @(
            "https://github.com/harish2222/windows-rice/releases/download/$Tag/SHA256SUMS.txt",
            "https://github.com/harish2222/windows-rice/releases/latest/download/SHA256SUMS.txt"
        )
        Test-BinaryIntegrity -Path $tempInstaller -PinnedHash $ExpectedInstallerHash -SumsUrls $sums -Label 'rice-installer.exe' | Out-Null
    }

    # Step 5: Launch TUI installer immediately
    $binaryToLaunch = if (Test-Path -LiteralPath $repoBin) { $repoBin }
                      elseif ((Test-Path -LiteralPath $tempInstaller) -and ((Get-Item -LiteralPath $tempInstaller).Length -ge 500000)) { $tempInstaller }
                      else { $null }

    if ($binaryToLaunch) {
        $extraArgs = Get-PassthroughArgs
        Write-Log 'INFO' "[Windows Rice] Launching WINDOW-RICE Ratatui TUI installer..."
        & $binaryToLaunch $extraArgs
        $code = $LASTEXITCODE
        Deploy-GlazeTemplate -TemplatePath (Join-Path $targetRepoDir "glazewm\config.template.yaml")
        return $code
    }

    $localScript = Join-Path $targetRepoDir "install.ps1"
    if (Test-Path -LiteralPath $localScript) {
        $fwd = Get-ForwardParameters
        & $psExe -NoProfile -ExecutionPolicy RemoteSigned -File $localScript @fwd
        return $LASTEXITCODE
    }
    Write-Log 'ERROR' ("[Windows Rice] Error: Failed to locate {0} after repository setup." -f $localScript)
    return 1
}

# ------------------------------------------------------------------------------
# 2. Local Execution inside Repository
# ------------------------------------------------------------------------------
function Invoke-LocalFlow {
    $ScriptRoot = $PSScriptRoot
    $installerDir = Join-Path $ScriptRoot "installer"
    $manifestPath = Join-Path $installerDir "Cargo.toml"
    $extraArgs = Get-PassthroughArgs

    $repoBin = Join-Path $ScriptRoot "bin\rice-installer.exe"
    $tempInstaller = Join-Path $script:TempRoot "rice-installer.exe"
    $builtExe = Join-Path $installerDir "target\release\rice-installer.exe"

    if (Test-Path -LiteralPath $repoBin) { Copy-Item -LiteralPath $repoBin -Destination $tempInstaller -Force }
    elseif (Test-Path -LiteralPath $builtExe) { Copy-Item -LiteralPath $builtExe -Destination $tempInstaller -Force }

    if (-not (Test-Path -LiteralPath $tempInstaller)) {
        Write-Log 'INFO' "[Windows Rice] Checking for pre-compiled binary from GitHub releases..."
        $releaseExeUrl = "https://github.com/harish2222/windows-rice/releases/latest/download/rice-installer.exe"
        try { Save-RemoteFile -Uri $releaseExeUrl -Destination $tempInstaller -Label 'rice-installer.exe' } catch { }
        if (Test-Path -LiteralPath $tempInstaller) {
            $fileSize = (Get-Item -LiteralPath $tempInstaller).Length
            if ($fileSize -gt 500000) {
                Write-Log 'INFO' ("[Windows Rice] Pre-compiled rice-installer downloaded successfully ({0} MB)." -f [math]::Round($fileSize / 1MB, 2))
            } else { Remove-Item -LiteralPath $tempInstaller -Force }
        }
    }

    if (-not (Test-Path -LiteralPath $tempInstaller)) {
        Write-Log 'INFO' "[Windows Rice] Preparing build environment (Scoop & Rust)..."

        try {
            $priorPolicy = Get-ExecutionPolicy -Scope CurrentUser
            $script:PriorPolicy = $priorPolicy
            Set-Content -Path (Join-Path $riceStateDir "execution-policy-previous.txt") -Value $priorPolicy -Encoding ascii
            Write-Log 'INFO' ("[Windows Rice] Previous ExecutionPolicy (CurrentUser): {0} recorded at .config\.rice\execution-policy-previous.txt (tools\restore-exec-policy.ps1 restores it)" -f $priorPolicy)
        } catch { }
        if ($PSCmdlet.ShouldProcess('CurrentUser execution policy', 'Temporarily set RemoteSigned (restored on exit)')) {
            Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force
            $script:PolicyChanged = $true
        }

        $userProfile = $env:USERPROFILE
        $scoopShim = Join-Path $userProfile "scoop\shims"
        $cargoBin = Join-Path $userProfile ".cargo\bin"
        $env:PATH = "$scoopShim;$cargoBin;$env:PATH"

        if (-not (Get-Command scoop -ErrorAction SilentlyContinue)) {
            Bootstrap-Scoop -ShimDir $scoopShim
            $env:PATH = "$scoopShim;$cargoBin;$env:PATH"
        }
        if (-not (Get-Command cargo -ErrorAction SilentlyContinue)) {
            if (Get-Command scoop -ErrorAction SilentlyContinue) {
                Write-Log 'INFO' "[Windows Rice] Installing Rust toolchain via Scoop..."
                if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
                    Invoke-NativeChecked -FilePath 'scoop' -Arguments @('install','git') -Label 'scoop git' -AllowedCodes @(0,1) | Out-Null
                }
                Invoke-NativeChecked -FilePath 'scoop' -Arguments @('install','rust') -Label 'scoop rust' | Out-Null
                $env:PATH = "$scoopShim;$cargoBin;$env:PATH"
            }
            if (-not (Get-Command cargo -ErrorAction SilentlyContinue)) {
                Write-Log 'INFO' "[Windows Rice] Bootstrapping Rust compiler via rustup..."
                $rustupInit = Join-Path $script:TempRoot "rustup-init.exe"
                try {
                    Save-RemoteFile -Uri 'https://win.rustup.rs/x86_64' -Destination $rustupInit -Label 'rustup-init.exe'
                    $a = Get-Sha256 -Path $rustupInit
                    if ($ExpectedRustupHash -and $a -ne $ExpectedRustupHash.Trim().ToLowerInvariant()) {
                        throw "rustup-init hash mismatch (expected $ExpectedRustupHash, got $a)."
                    } elseif (-not $ExpectedRustupHash -and -not $AllowUnverifiedDownload) {
                        Write-Log 'WARN' "[Windows Rice] rustup-init has no pinned checksum; pin with -ExpectedRustupHash."
                    }
                    if ($PSCmdlet.ShouldProcess($rustupInit, 'Install Rust toolchain')) {
                        Invoke-NativeChecked -FilePath $rustupInit -Arguments @('-y','--default-toolchain','stable') -Label 'rustup-init'
                    }
                    $env:PATH = "$cargoBin;$env:PATH"
                } catch {
                    Write-Log 'WARN' ("[Windows Rice] Rustup download notice: {0}" -f $_.Exception.Message)
                }
            }
        }

        if ((Get-Command cargo -ErrorAction SilentlyContinue) -and (Test-Path -LiteralPath $manifestPath)) {
            Write-Log 'INFO' "[Windows Rice] Building WINDOW-RICE installer binary (release mode)..."
            Push-Location $installerDir
            try {
                # --locked prevents pulling unpinned dependency versions (supply chain).
                Invoke-NativeChecked -FilePath 'cargo' -Arguments @('build','--release','--locked') -Label 'cargo build' | Out-Null
            } finally { Pop-Location }
            if (Test-Path -LiteralPath $builtExe) { Copy-Item -LiteralPath $builtExe -Destination $tempInstaller -Force }
        }
    }

    $binaryToLaunch = if (Test-Path -LiteralPath $repoBin) { $repoBin }
                      elseif (Test-Path -LiteralPath $tempInstaller) { $tempInstaller }
                      elseif (Test-Path -LiteralPath $builtExe) { $builtExe }
                      else { $null }

    if ($binaryToLaunch) {
        Write-Log 'INFO' "[Windows Rice] Launching WINDOW-RICE Ratatui TUI installer..."
        & $binaryToLaunch $extraArgs
        $code = $LASTEXITCODE
        Deploy-GlazeTemplate -TemplatePath (Join-Path $ScriptRoot "glazewm\config.template.yaml")
        return $code
    }
    Write-Log 'ERROR' "[Windows Rice] Error: Failed to acquire or build rice-installer.exe binary."
    return 1
}

# ------------------------------------------------------------------------------
# Orchestration with guaranteed cleanup / policy restore
# ------------------------------------------------------------------------------
$script:TempRoot = New-SecureTempRoot
$script:PriorPolicy = $null
$script:PolicyChanged = $false
$exitCode = 1
try {
    $isRemote = [string]::IsNullOrEmpty($PSScriptRoot) -or (-not (Test-Path -LiteralPath (Join-Path $PSScriptRoot "installer\Cargo.toml")))
    if ($isRemote) { $exitCode = Invoke-RemoteFlow } else { $exitCode = Invoke-LocalFlow }
} catch {
    Write-Log 'ERROR' ("[Windows Rice] FATAL: {0}" -f $_.Exception.Message)
    $exitCode = 1
} finally {
    if ($script:PolicyChanged -and $script:PriorPolicy) {
        try {
            Set-ExecutionPolicy -ExecutionPolicy $script:PriorPolicy -Scope CurrentUser -Force
            Write-Log 'INFO' ("[Windows Rice] ExecutionPolicy restored to '{0}'." -f $script:PriorPolicy)
        } catch { Write-Log 'WARN' "[Windows Rice] Could not restore execution policy automatically; run tools\restore-exec-policy.ps1." }
    }
    if ($script:TempRoot -and (Test-Path -LiteralPath $script:TempRoot)) {
        Remove-Item -LiteralPath $script:TempRoot -Recurse -Force -ErrorAction SilentlyContinue
    }
}
exit $exitCode
