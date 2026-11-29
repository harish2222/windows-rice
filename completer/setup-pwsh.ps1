# ============================================================================
# setup-pwsh.ps1 - safely-named companion config for PowerShell 7 / 5.1.
# Owns: lazy carapace TAB completion + completer function + self-completion.
# Sourced by ONE guarded line in Microsoft.PowerShell_profile.ps1.
# Startup cost: function/closure definitions + one key binding only (no probing).
# ============================================================================

$env:CARAPACE_BRIDGES = 'zsh,fish,bash,inshellisense'

# --- 1. Lazy carapace TAB completion (fix for "TAB not working") ------------
$carapacePath = Join-Path $env:USERPROFILE 'scoop\shims\carapace.exe'
if (Test-Path $carapacePath) {
    Set-Alias -Name carapace -Value $carapacePath -Force
    $script:CarapaceCache = Join-Path $env:LOCALAPPDATA 'carapace\init\init-powershell-cached.ps1'
    $script:CarapaceLoaded = $false

    function Enable-Carapace {
        if ($script:CarapaceLoaded) { return }
        $script:CarapaceLoaded = $true
        if (Test-Path -LiteralPath $script:CarapaceCache) {
            . $script:CarapaceCache
        }
    }

    $script:InvokeTabCompletion = {
        Enable-Carapace
        [Microsoft.PowerShell.PSConsoleReadLine]::MenuComplete()
    }

    if ($Host.Name -eq 'ConsoleHost') {
        if ($script:InvokeTabCompletion) {
            Set-PSReadLineKeyHandler -Key Tab -ScriptBlock $script:InvokeTabCompletion
        }
        else {
            Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete
        }
    }
}

# --- 2. Load the completer function library ---------------------------------
$script:CompleterLib = 'Z:\Projects\Completer\completer.ps1'
if (Test-Path -LiteralPath $script:CompleterLib) {
    . $script:CompleterLib
}

# --- 3. Self-completion: complete `completer`'s own arguments ---------------
if (Get-Command -Name Register-ArgumentCompleter -ErrorAction SilentlyContinue) {
    $actions = @('list','update','alias','zoxide','pwsh','powershell','bash','zsh','fish','sh','nu','xonsh','elvish','cmd','tcsh','ksh','ion','oil','yash','opencode','carapace')
    $selfComplete = {
        param($commandName, $parameterName, $wordToComplete, $commandAst, $fakeBoundParameters)
        $actions | Where-Object { $_ -like "$wordToComplete*" } |
            ForEach-Object { [System.Management.Automation.CompletionResult]::new($_,$_,'ParameterValue',$_) }
    }
    foreach ($p in 'Action','Program','LinkMode') {
        Register-ArgumentCompleter -CommandName completer -ParameterName $p -ScriptBlock $selfComplete
    }
}
