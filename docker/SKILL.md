---
name: docker
description: How to read, edit and verify the Window-Rice container test harness; trigger when an agent touches its files.
license: MIT
---
# Container Test Harness
## Purpose
Host-side scripts and containerfiles that run the full Window-Rice verification suite (builds, 33 cargo units, YASB units, 81 E2E) in an isolated Windows container; the live desktop config is never mounted.
## Config file inventory
| File | Purpose |
| --- | --- |
| Dockerfile, Conformance.Containerfile | Bake a repo copy at `C:\repo` into the test image. |
| run-rice-tests.ps1 | Preflight (engine + Windows OSType), build, run, propagate exit code. |
| run-conformance-in-container.ps1, run-in-container.ps1, run-revoke-behavior.ps1 | In-container suite runners. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep the container-only policy: no host exec, no mount of the live master config.
- Preserve the Windows-container OSType guard in `run-rice-tests.ps1`; podman cannot substitute.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up any script before overwriting it.
## Verification commands
- `pwsh -NoProfile -ExecutionPolicy Bypass -File docker\run-rice-tests.ps1 -NoRebuild`.
- `docker info --format "{{.OSType}}"` to confirm Windows containers are selected.
## UI/UX notes
No user-facing UI; no dedicated DESIGN.md.
