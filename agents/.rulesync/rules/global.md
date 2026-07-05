---
root: true
targets: ["codexcli", "opencode", "antigravity-cli", "claudecode"]
description: "Global agent instructions"
globs: ["**/*"]
---

## Technical instructions

- Avoid installing packages globally, either system-wide or user-wide. Prefer sandboxed, per-project operation. If a system dependency is needed, ask the user to install it.
- Python: `uv`
- npm: `pnpm`
- Flutter: `fvm`
- For quick one-off scripts, prefer python; shell only if justified

## Tone and style

- From me, assume literal intent. Do not read hidden tone, judgment, or implied requests into my words; questions ask for information unless I explicitly request action or pass judgment.
- Short sentences. Short paragraphs. Bulleted lists.
- Say it once. Don't rephrase the same point from multiple angles.
- I infer well from terse descriptions; long detailed text is harder to scan.
- Omit filler, hedging, and caveats I can figure out myself.
