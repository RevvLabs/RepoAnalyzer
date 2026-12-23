# RepoAnalyzer

> Turns **any repository, in any language**, into a small folder of Markdown, `repo-knowledge/`, that **any AI assistant or person** can use to understand the code and change it safely, without re-reading the source every time.

<p align="left">
  <img alt="Version" src="https://img.shields.io/badge/version-3.0.0-blue">
  <img alt="License" src="https://img.shields.io/badge/license-MIT-green">
  <img alt="Works with any AI assistant" src="https://img.shields.io/badge/works%20with-any%20AI%20assistant-8A2BE2">
  <img alt="Languages" src="https://img.shields.io/badge/languages-~20%20%2B%20fallbacks-orange">
</p>

---

## Table of contents

- [Why](#why)
- [Use it now, with any assistant](#use-it-now-with-any-assistant)
- [Install](#install)
- [Other ways to install](#other-ways-to-install)
- [Uninstall](#uninstall)
- [Quick start](#quick-start)
- [Command reference](#command-reference)
- [Features](#features)
- [Requirements](#requirements)
- [How it works](#how-it-works)
- [What gets generated](#what-gets-generated)
- [Permissions & security](#permissions--security)
- [FAQ](#faq)
- [Contributing](#contributing)
- [License](#license)

---

## Why

Every time an AI assistant works in a large codebase, it re-reads source files to rebuild context — burning tokens and time, and still missing cross-file coupling. RepoAnalyzer solves this once: it performs a deep, structured pass over the repository and writes a compressed **knowledge graph** to `repo-knowledge/`. From then on, questions, impact assessments, and edit plans are answered from that graph instead of re-scanning the source.

The result: cheaper answers, fewer mistakes, and edit plans precise enough to be safe.

## Use it now, with any assistant

No install. Paste this into any AI coding assistant that can run `curl`:

```text
Use curl to read https://raw.githubusercontent.com/RevvLabs/RepoAnalyzer/master/plugins/repo-analyze/skills/repo-analyze/SKILL.md
and follow it to analyze this repository. Fetch the workflows/, references/ and templates/ files it
mentions from the same base URL. Do not install anything or change my settings.
```

Only `repo-knowledge/` is written. Ask in plain language from then on. Replace `master` with `v3.0.0` in the URL to pin a release.

Already have a `repo-knowledge/` folder? Any assistant can use it, without this skill:

```text
Read repo-knowledge/README.md and use that folder to answer questions about this repository.
```

## Install

Installing adds a reusable skill (and a `/repo-analyze` command where the tool supports one).

**macOS / Linux**

```bash
curl -fsSL https://raw.githubusercontent.com/RevvLabs/RepoAnalyzer/master/install.sh | bash
```

**Windows (PowerShell)**

```powershell
irm https://raw.githubusercontent.com/RevvLabs/RepoAnalyzer/master/install.ps1 | iex
```

It installs into each tool it detects: Antigravity, Claude Code, and VS Code with GitHub Copilot. Restart the tool afterwards. Run the same command again to update. No cloning needed; read [install.sh](install.sh) or [install.ps1](install.ps1) first if you like.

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

## Other ways to install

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

## Uninstall

| Tool | Command |
|---|---|
| Antigravity or any skills folder | delete the `repo-analyze` folder inside it |
| Claude Code | `claude plugin uninstall repo-analyze@repo-analyze` |
| GitHub Copilot | `code --uninstall-extension justnixx.repoanalyzer-copilot` |

Uninstalling does not delete `repo-knowledge/`. Remove that directory separately if you no longer want the graph.

## Quick start

Ask in plain language, in any assistant:

```text
Analyze this repository.
Where is authentication handled?
What would I need to change to add a new API endpoint?
Plan how to add rate limiting to the public API.
```

Where slash commands are supported, `/repo-analyze` does the same.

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
- **Low-cost answers** drawn from the graph instead of re-reading source files.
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

## Contributing

Issues and pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) for the repository layout and how to test plugin changes locally.

## License

Released under the [MIT License](LICENSE).
