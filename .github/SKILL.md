---
name: .github
description: How to read, edit and verify GitHub Actions workflow definitions; trigger when an agent touches its files.
license: MIT
---
# GitHub Actions Workflows
## Purpose
Defines CI and release automation for the Window-Rice repository. These YAML files run in CI, so changes must be syntax-valid and least-privilege.
## Config file inventory
| File | Purpose |
| --- | --- |
| workflows/ci.yml | Continuous integration checks. |
| workflows/release.yml | Release/publish pipeline. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Keep existing triggers, job names and permission blocks intact unless asked to change them.
- Do not add third-party actions or secrets to workflow files without explicit approval.
- Validate YAML indentation (two spaces) after every edit.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, tokens and machine identifiers are untouched.
- Back up any workflow file before overwriting it.
## Verification commands
- `Get-Content C:\Users\haris\.config\.github\workflows\ci.yml`.
- `git -C C:\Users\haris\.config diff --check` to catch whitespace/YAML issues.
## UI/UX notes
No user-facing UI; no dedicated DESIGN.md.
