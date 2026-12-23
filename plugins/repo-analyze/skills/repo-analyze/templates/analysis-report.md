**The full graph lives in `repo-knowledge/` — the chat report is a receipt, not a copy of it.** Do not reprint route lists, model fields, flows, or config keys in chat; they are already on disk and re-printing them doubles the token cost of the analysis. The user asks follow-ups and you answer from the store.

Default to the **RECEIPT** format below for every repo. Only expand to **DETAIL** if the user explicitly asks for a full written summary in chat (e.g. "give me the whole breakdown here").

---

# RECEIPT FORMAT (default)

Exactly this shape, nothing before or after it:

```
[Project] analyzed: [stack] · [type] · [N files] · health [X.X/10]
Entry: [path → what it starts]
Store: repo-knowledge/ (~[K] tokens) · confidence [N/M]
Fix first: [one line; only if a health dimension < 7]
Ask anything, or `--help` for commands.
```

---

# DETAIL FORMAT (only on explicit request)

Use only when the user asks for the breakdown in chat. Keep one line per item; never reproduce code or field-by-field model dumps already in the store.

```
# [Project Name] — Repository Intelligence

What: [2 sentences — language, type, purpose, scale]
Pattern: [core architectural pattern, 1 line]

Stack: [one line per real layer: HTTP / DB+ORM / Auth / Cache / Queue / Frontend — omit absent ones]
Entry: [path → what it starts]
Modules: [domain: one-sentence responsibility — one line each]
Routes: [domain group: N routes, auth requirement — one line per group]
Models: [Name: key fields → relations — one line each]
Deps: hubs [list+counts] · external [list] · events [if any]
Flows: [name: trigger → key steps → outcome — one line each]
Config: [KEY: what it controls — one line each]

Health [X.X/10]: Doc [X] · Deps [X] · Tests [X] · CI [X] · Activity [level]
Recommendations: [1–3, only for dimensions < 7]

Store: repo-knowledge/ — index, architecture, routes, data-model, dependencies, flows, config, file-index
Token economy: read [N] · grep-indexed [M] · store ~[K] tokens (~[P]% smaller than ~[S]-token source) · confidence [N/M]
```

---

# COMMAND TABLE

Print **only for `--help`**:

```
---

## 🧭 What you can do next

| Want to… | Run |
|----------|-----|
| Ask anything about this repo | just ask — I answer from the graph, no re-scan |
| Plan a change precisely (verified file:line plan before editing) | `/repo-analyze --change <intent>` |
| See the blast radius of editing a symbol | `/repo-analyze --impact <symbol>` |
| Trace an execution flow end-to-end | `/repo-analyze --flow <name>` |
| Deep-dive a data model + its relations | `/repo-analyze --model <name>` |
| Deep-dive a module + its callers | `/repo-analyze --module <name>` |
| Check freshness & coverage | `/repo-analyze --status` |
| Refresh after you commit | `/repo-analyze --update` |
| Force a clean rebuild (stale / corrupt / refactored) | `/repo-analyze --rebuild` |
| Shorter or fuller replies | add `--verbosity lite\|full\|ultra` |
```
