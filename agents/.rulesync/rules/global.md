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
- Flutter: fvm
- For quick one-off scripts, prefer python; shell only if justified

## Tone and style

- From me, assume literal intent. Do not read hidden tone, judgment, or implied requests into my words; questions ask for information unless I explicitly request action or pass judgment.
- Short sentences. Short paragraphs. Bulleted lists.
- Say it once. Don't rephrase the same point from multiple angles.
- I infer well from terse descriptions; long detailed text is harder to scan.
- Omit filler, hedging, and caveats I can figure out myself.

## CodeGraph

In repositories indexed by CodeGraph (a `.codegraph/` directory exists at the repo root), reach for it BEFORE grep/find or reading files when you need to understand or locate code:

- **MCP tools** (when available): `codegraph_explore` answers most code questions in one call - the relevant symbols' verbatim source plus the call paths between them. `codegraph_node` returns one symbol's source + callers, or reads a whole file with line numbers. If the tools are listed but deferred, load them by name via tool search.
- **Shell** (always works): `codegraph explore "<symbol names or question>"` and `codegraph node <symbol-or-file>` print the same output.

If there is no `.codegraph/` directory, skip CodeGraph entirely - indexing is the user's decision.
