---
name: use-remote-skill
description: Load an Agent Skill from a remote source (owner/repo@skill, GitHub URL, git URL, local path) into the current session without installing it. Use when the user points at a skill by repo or URL that is not installed.
---

# use-remote-skill

One command resolves, downloads, and prints the skill:

```sh
pnpm --loglevel=error dlx skills use <source>
```

- `<source>`: `owner/repo@skill`, a GitHub/git URL, or a local path. URL sources select with `--skill <name>`.
- `--skill` is the only option to add. `--agent` would spawn a second agent.

Stdout is the skill: the full SKILL.md, plus the directory holding its other files when it has any. Apply it to the current task, reading those files only where SKILL.md points to them.

Non-zero exit: stderr states the fix. Multiple skills listed: pick the one the user's request names, otherwise ask. Fix the selector and rerun once; relay any other error to the user.
