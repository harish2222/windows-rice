---
name: tests
description: How to read, edit and verify the E2E test suite; trigger when an agent touches its files.
license: MIT
---
# E2E Test Suite
## Purpose
Holds end-to-end tests referenced by the container test harness (81 E2E cases). These run in-container against a baked repo copy, never against the live master config.
## Config file inventory
| File | Purpose |
| --- | --- |
| e2e/ | End-to-end test definitions/specs. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep tests hermetic: no writes to the live `~/.config` tree from test code.
- Preserve existing test IDs/names; the harness may reference them by exact string.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, machine identifiers and credential files are untouched.
- Back up any test file before overwriting it.
## Verification commands
- `pwsh -NoProfile -ExecutionPolicy Bypass -File docker\run-rice-tests.ps1 -NoRebuild`.
- `Get-ChildItem C:\Users\haris\.config\tests\e2e` to list the suite.
## UI/UX notes
No user-facing UI; no dedicated DESIGN.md.
