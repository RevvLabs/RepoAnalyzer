# [Project Name] — Symbol & File Index

The exact layer of the store: real paths and line numbers, never pattern-collapsed.
Readers **search** this file instead of loading it, so every entry is a self-contained block that starts with the symbol name and ends with a blank line.

---

## Symbol Cross-Reference

```
[SymbolName] — [file:line]
  used by: [file] L[n]([context]), L[n]; [file] L[n]
  DB: [table] · migration: [file]                    ← omit if none
  frontend: [type file:line] → [component file:line]  ← omit if none
  change order: 1. [file] [what] 2. [file] [what]
```

## File Map

Non-trivial source files grouped by layer (use the layers this repo actually has). Skip generated, vendored, and test files.

```
## [Layer]
[file path]
  [SymbolName] L[n] — [one line]
```

## Entry Chains

One block per route, command, export, or event consumer.

```
[METHOD path | command | export | event]
  Handler: [file:line] · Middleware: [names]
  Service: [file:line] · Data: [file:line] · Tables: [names] · Emits: [events]
```

Omit fields that do not apply.
