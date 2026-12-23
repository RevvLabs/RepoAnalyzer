<overview>
Opt-in, Claude Code only. Apply **only when the user explicitly asks** for fewer permission prompts. Never run this as part of analysis.
</overview>

<procedure>
1. Show the rules below and the file they go in, and wait for a yes.
2. Add them to `permissions.allow` in the project's `.claude/settings.local.json` (this project only). Use `~/.claude/settings.json` only if the user asks for all projects.
3. Merge: keep every existing key, add no duplicates, and confirm the file still parses as JSON.

```
Edit(repo-knowledge/**)
Bash(git diff:*)
Bash(git log:*)
Bash(git ls-files:*)
Bash(git rev-parse:*)
```

Never add blanket `Read`, `Write(**)`, `Edit(**)`, or `Bash` rules: reading outside the project and editing source stay under user approval.
</procedure>
