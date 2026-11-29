---
name: .mcp
description: How to read, edit and verify MCP audit and policy state; trigger when an agent touches its files.
license: MIT
---
# MCP Audit And Policy State
## Purpose
Holds MCP server policies, audit reports, attestations, SBOMs, baselines and agent-run history used for security review.
## Config file inventory
| File | Purpose |
| --- | --- |
| agent-clis/, agent-runs/ | Agent CLI definitions and recorded runs. |
| attestations/, audit/, reviews/ | Security attestations and review artifacts. |
| baselines/, sbom/ | Known-good baselines and software bill of materials. |
| memory/, policies/, reports/ | Agent memory snapshots, policies and generated reports. |
## Editing rules
- Use the Edit tool with exact strings; never Python scripts and never AutoHotkey.
- Treat audits, attestations and SBOMs as evidence: append, never silently rewrite.
- Preserve JSON/YAML validity in every report file.
## Safety constraints
- Never git push unless explicitly asked; no out-of-scope deletes; no installs.
- Secrets, tokens, credentials and machine identifiers are untouched.
- Back up any evidence file before overwriting it.
## Verification commands
- `Get-ChildItem -Force C:\Users\haris\.config\.mcp` to confirm subdir layout.
- `git -C C:\Users\haris\.config status --short -- .mcp` to inspect changes.
## UI/UX notes
No user-facing UI; no dedicated DESIGN.md.
