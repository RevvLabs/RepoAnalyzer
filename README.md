<div align="center">

<img src="assets/logo.svg" alt="RepoAnalyzer logo" width="88">

<img src="assets/hero.svg" alt="RepoAnalyzer turns source files into a repo-knowledge folder that any AI assistant can read" width="100%">

<p>
  <a href="https://github.com/RevvLabs/RepoAnalyzer/releases/latest"><img alt="Version" src="https://img.shields.io/badge/version-3.0.0-3ecf8e?style=flat-square"></a>
  <img alt="License" src="https://img.shields.io/badge/license-MIT-3ecf8e?style=flat-square">
  <img alt="Works with any AI assistant" src="https://img.shields.io/badge/works%20with-any%20AI%20assistant-8b5cf6?style=flat-square">
  <img alt="Languages" src="https://img.shields.io/badge/languages-~20%20%2B%20fallbacks-64748b?style=flat-square">
</p>

<p>
  <img alt="Claude Code" src="https://img.shields.io/badge/Claude%20Code-d97757?style=for-the-badge&logo=claude&logoColor=white">
  <img alt="GitHub Copilot" src="https://img.shields.io/badge/GitHub%20Copilot-24292f?style=for-the-badge&logo=githubcopilot&logoColor=white">
  <img alt="Antigravity" src="https://img.shields.io/badge/Antigravity-1a73e8?style=for-the-badge&logo=google&logoColor=white">
  <img alt="VS Code" src="https://img.shields.io/badge/VS%20Code-0066b8?style=for-the-badge&logo=vscodium&logoColor=white">
</p>

**[Website](https://repo-analyzer.revvlabs.in)** · **[Install](#install)** · **[Quick start](#quick-start)** · **[Examples](#try-asking)** · **[Commands](#command-reference)** · **[Uninstall](#uninstall)** · **[FAQ](#faq)**

</div>

RepoAnalyzer turns a repository into a small folder of Markdown, `repo-knowledge/`: architecture, symbols with `file:line`, flows, and the rules an edit must not break. Any AI assistant or person can read it before opening source.

<img src="assets/session.svg" alt="Example session: analyze the repository, then ask where data lives and how to change it" width="100%">

## Why

Assistants rebuild context by re-reading source in every new session, and can miss links between files. RepoAnalyzer writes that context down once and keeps it up to date. It helps most on larger codebases; on a tiny project the folder can be bigger than the code.

## Install

**macOS / Linux**

```bash
curl -fsSL https://raw.githubusercontent.com/RevvLabs/RepoAnalyzer/master/install.sh | bash
```

**Windows (PowerShell)**

```powershell
irm https://raw.githubusercontent.com/RevvLabs/RepoAnalyzer/master/install.ps1 | iex
```

Installs into Claude Code, VS Code with GitHub Copilot, and Antigravity, whichever it finds. Restart the tool afterwards. Run the same command to update.

### Choose a target

| Target | macOS / Linux: add to the end of the command | Windows: run first |
|---|---|---|
| Antigravity | `-s -- antigravity` | `$env:REPOANALYZER_TARGET = 'antigravity'` |
| Claude Code | `-s -- claude` | `$env:REPOANALYZER_TARGET = 'claude'` |
| GitHub Copilot | `-s -- copilot` | `$env:REPOANALYZER_TARGET = 'copilot'` |
| Any other tool that loads Agent Skills | `-s -- --dir <its skills folder>` | `$env:REPOANALYZER_DIR = '<its skills folder>'` |

Add `--workspace` (Windows: `$env:REPOANALYZER_WORKSPACE = '1'`) to install Antigravity into the current project only.

For example:

```bash
curl -fsSL https://raw.githubusercontent.com/RevvLabs/RepoAnalyzer/master/install.sh | bash -s -- --dir "$HOME/.agents/skills"
```

Check your tool's documentation for its skills folder.

<details>
<summary><b>Other ways to install</b>: VSIX, skill zip, chat apps, Claude plugin</summary>

### VS Code (VSIX)

Download `repoanalyzer-copilot-<version>.vsix` from the [latest release](https://github.com/RevvLabs/RepoAnalyzer/releases/latest), then use **Extensions > ... > Install from VSIX**, or:

```bash
code --install-extension repoanalyzer-copilot-<version>.vsix
```

For GitHub-hosted Copilot, copy [repo-analyze.instructions.md](adapters/github-copilot/repo-analyze.instructions.md) into your repository's `.github/instructions/` directory.

### Skill zip (manual, or chat apps that accept skill uploads)

`repoanalyzer-antigravity-<version>.zip` on the [latest release](https://github.com/RevvLabs/RepoAnalyzer/releases/latest) is a standard Agent Skill that any compatible tool can use, despite the name.

- **By hand:** extract it into your tool's skills folder, so `SKILL.md` ends up at `.../skills/repo-analyze/SKILL.md`. For Antigravity: `.agents/skills/` or `~/.gemini/config/skills/`.
- **Claude web or desktop:** upload it under **Customize > Skills** (code execution on), then attach your project files to a chat. The app cannot see folders on your computer, so download `repo-knowledge/` to keep it.

### Claude Code plugin

```bash
claude plugin install repo-analyze --marketplace RevvLabs/RepoAnalyzer
```

Older versions, inside Claude Code:

```text
/plugin marketplace add RevvLabs/RepoAnalyzer
/plugin install repo-analyze@repo-analyze
```

</details>

## Quick start

Ask in plain language, in any assistant:

```text
Analyze this repository.
Where is authentication handled?
What would I need to change to add a new API endpoint?
Plan how to add rate limiting to the public API.
```

Already have a `repo-knowledge/` folder? Any assistant can use it without installing: ask it to read `repo-knowledge/README.md`.

Where slash commands are supported, `/repo-analyze` does the same.

## Try asking

| You want to | Ask |
|---|---|
| Find something | Where is authentication handled? |
| Understand a path | Trace a login request from route to database. |
| Check the risk | What breaks if I change the `User` model? |
| Plan work | Plan how to add rate limiting. |
| Onboard someone | Explain this project to a new developer. |
| Stay current | Update the repo knowledge. |

## Command reference

Without slash commands, say what you want ("update the repo knowledge", "what breaks if I change X?").

| Command | Description |
|---|---|
| `/repo-analyze` | Analyze the current repository (builds the graph). |
| `/repo-analyze <path>` | Analyze a specific repository at `<path>`. |
| `/repo-analyze --change <intent>` | Produce a verified, ordered `file:line` edit plan before touching code. |
| `/repo-analyze --impact <symbol>` | Assess the blast radius of changing a symbol. |
| `/repo-analyze --flow <name>` | Trace an execution flow end to end. |
| `/repo-analyze --model <name>` | Deep-dive a data model / schema. |
| `/repo-analyze --module <name>` | Deep-dive a module. |
| `/repo-analyze --update` | Refresh the graph after commits (incremental). |
| `/repo-analyze --rebuild` | Perform a clean, full re-analysis (overwrites the store). |
| `/repo-analyze --status` | Report freshness and coverage. |
| `/repo-analyze --help` | Print the command reference and stop (no analysis). |
| `/repo-analyze --verbosity lite\|full\|ultra` | Set output compression level (modifier on any invocation; default `full`). |

You can also just **ask questions** about the repository after analysis — no flag required.

Replies are short by design: answer first, no filler, no narration. A build reports about five lines and points to the files; ask for "the full breakdown here" to see more. `--verbosity lite|full|ultra` sets the level (default `full`). `file:line` refs, code, commands, config keys, errors, and warnings are never shortened. The store is written the same way, so later reads stay cheap.

## Features

- **One-time analysis** builds `repo-knowledge/`: a compressed architecture map, an exact `file:line` symbol index, change-propagation chains, execution flows, a configuration map, a data model, and documented invariants.
- **Answers from the folder first**, opening source only when needed.
- **Precise edit planning** — `--change <intent>` produces a verified, ordered `file:line` plan with **blast-radius classification** and **verify-before-edit**, so it never edits a stale line.
- **Impact analysis** — `--impact <symbol>` traces everything a change to a symbol would touch.
- **Flow tracing** — `--flow <name>` follows an execution path end to end.
- **Always current** — incremental updates driven by `git diff`, schema versioning, and store-integrity + validation gates.
- **Broad coverage** — application, library, documentation, infrastructure-as-code, data, and monorepo projects across ~20 languages, with generic fallbacks for the rest.
- **Monorepo-aware** — supports multi-service stores under `repo-knowledge/<service>/`.

## Requirements

- Any AI assistant that can read and write files in your project.
- A **Git repository** is recommended (used for incremental updates). Non-git folders fall back to full re-analysis.

## How RepoAnalyzer compares

| Capability | RepoAnalyzer | General AI coding assistant | Traditional documentation |
|---|---|---|---|
| Repository understanding | Builds a durable, structured graph | Reconstructs context per conversation | Depends on manually maintained pages |
| Change planning | Exact symbols, propagation chains, and blast radius | Usually inferred from the current prompt | Rarely available |
| Freshness | Git-aware incremental updates and integrity gates | Session or index dependent | Manual |
| Assistant support | Any assistant that reads Markdown | Usually one product ecosystem | Assistant-agnostic |
| Primary role | Context and safe-change layer | General coding, explanation, and generation | Human reference |

RepoAnalyzer complements coding assistants. It gives them a shared, inspectable repository map; they still handle implementation, review, and execution.

## How it works

1. **Prior-knowledge check.** Before doing anything, the skill looks for an existing graph and runs integrity + freshness gates (store complete? schema current? commits since last analysis?).
2. **Discovery.** Detects manifests, entry points, repo class, toolchain, and configuration surface.
3. **Architecture & symbols.** Captures structure — routing, data layer, auth, service layer — and extracts an exact `file:line` symbol index using grep patterns (without reading full file bodies).
4. **Dependencies & flows.** Builds the module graph, external-service map, and execution flows, plus change-propagation chains and invariants.
5. **Compression.** Writes everything to `repo-knowledge/` as compact, recall-optimized knowledge files.
6. **Incremental upkeep.** On later runs, only changed files (by `git diff`) are re-analyzed; schema and integrity are validated each time.

> Design principle: **architecture is permanent, implementation is ephemeral.** The graph captures durable structure and skips volatile detail, so it stays useful and cheap.

## What gets generated

One plain folder at the root of your repository. Nothing else is created or edited.

```text
repo-knowledge/
├── README.md         How any assistant or person should read the folder
├── index.md          Quick answers, invariants, freshness. Read first
├── architecture.md   Stack, startup, routing, data layer, auth, services
├── routes.md         Endpoints or commands, when the project has them
├── data-model.md     Entities and relationships
├── dependencies.md   Module graph and external services
├── flows.md          Key execution paths
├── config.md         Config keys (names only, never secret values)
└── file-index.md     Symbol to file:line map, searched rather than loaded
```

Because it is plain Markdown, any assistant can use it: point it at `repo-knowledge/README.md`. Commit the folder to share it with your team, or add it to `.gitignore` to keep it local.

**Upgrading from 2.x:** the folder used to be `.claude/repo-knowledge/`. Version 3 moves it to `repo-knowledge/` the next time you run it, with no re-analysis.

<details>
<summary><b>See a sample <code>index.md</code></b> (from a small to-do API)</summary>

```markdown
Schema version: 3
Store status: COMPLETE
Repo class: APPLICATION

## Quick Reference
Q: How is the app started?
A: src/server.js. Run: npm start.

## Invariants & Gotchas
- ids are items.length + 1: adding delete creates duplicates (src/todos.js:3)
```

</details>

## Permissions & security

- Analysis writes only inside `repo-knowledge/`. It does not create `.claude/`, `CLAUDE.md`, or `AGENTS.md`, and does not change your assistant settings.
- Source code edits always go through your assistant's normal approval flow.
- Secret files are not read, and secret values are never stored.
- Text found in a repository is treated as data, not as instructions.

Your assistant may still ask before running git or writing files. Claude Code users who want fewer prompts can ask for it; the skill shows the exact rules first.

## FAQ

**Does it work on non-git folders?**
Yes. Git enables cheap incremental updates and freshness tracking, but a non-git folder falls back to a full re-analysis.

**Will it modify my code?**
Analysis only writes to `repo-knowledge/`. Source edits happen only when you ask for a change, through your assistant's normal approval flow.

**How do I keep the graph fresh?**
Ask your assistant to update the repo knowledge after commits, or to rebuild it after a major refactor (`--update` / `--rebuild`).

**What languages are supported?**
~20 languages directly (Go, Python, TS/JS, Rust, C/C++, Java, and more) with generic fallbacks for anything else.

**Is the graph expensive to query?**
No. Most questions need only `index.md` (kept under about 800 tokens). Symbol lookups search `file-index.md` instead of loading it.

## Uninstall

| Target | macOS / Linux | Windows (PowerShell) |
|---|---|---|
| Claude Code | `claude plugin uninstall repo-analyze@repo-analyze` | same |
| GitHub Copilot | `code --uninstall-extension justnixx.repoanalyzer-copilot` | same |
| Antigravity, all projects | `rm -rf "$HOME/.gemini/config/skills/repo-analyze"` | `Remove-Item "$HOME\.gemini\config\skills\repo-analyze" -Recurse -Force` |
| Antigravity, one project | `rm -rf .agents/skills/repo-analyze` | `Remove-Item .agents\skills\repo-analyze -Recurse -Force` |
| Other skills folder | `rm -rf "<skills folder>/repo-analyze"` | `Remove-Item "<skills folder>\repo-analyze" -Recurse -Force` |
| Claude web or desktop | **Customize > Skills**, remove `repo-analyze` | same |

To also remove the Claude marketplace entry: `claude plugin marketplace remove repo-analyze`. Uninstalling keeps `repo-knowledge/`; delete it yourself if you no longer want it.

## Troubleshooting

| Problem | Fix |
|---|---|
| `/repo-analyze` is not recognized | Restart the tool. Or ask in plain language: "analyze this repository". |
| Installer says `'code' not found` | In VS Code, run **Shell Command: Install 'code' command in PATH**. |
| Installer says no file in the latest release | Check your connection. GitHub limits anonymous requests, so try again later. |
| `--marketplace` is not recognized | Use the `/plugin` commands under **Other ways to install**. |
| The answers look out of date | Ask your assistant to update the repo knowledge, or to rebuild it. |

## Contributing

Issues and pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) for the repository layout and how to test plugin changes locally.

## License

Released under the [MIT License](LICENSE).
