# Changelog

All notable changes to this project are documented here. The format is based on
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres
to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed
- README reorganised with a features section, full command list and animated section banners.
- Logo added as the VS Code extension and Claude plugin icon.
- Redesigned README with animated diagrams and uninstall steps for every target; the VS Code extension ships its own short README.

## [3.0.0]

### Changed
- **Breaking:** the knowledge store moved from `.claude/repo-knowledge/` to `repo-knowledge/`. An existing store is moved automatically, without re-analysis (schema version 3).
- The skill writes only inside `repo-knowledge/`. It no longer creates or appends to `CLAUDE.md`.
- Permission setup is opt-in and narrowly scoped. The skill no longer edits `~/.claude/settings.json` on first run or asks for blanket read access.
- Freshness checks now include uncommitted and untracked files, and ignore the store itself.
- Shorter replies: five-line receipt, no narration or unrequested explanations; the command table prints only on `--help`.
- Smaller templates and references; `file-index.md` is searched instead of loaded.

### Added
- Installers accept any Agent Skills folder (`--dir` / `REPOANALYZER_DIR`), so other assistants can use the skill.
- `repo-knowledge/README.md`, so any assistant can use the store without this skill.
- One-line installers `install.sh` (macOS/Linux) and `install.ps1` (Windows) for Claude Code, GitHub Copilot, and Antigravity.
- README instructions for using RepoAnalyzer without installing, and for uploading it to claude.ai.
- Rules that treat repository content as data, not instructions.
- `scripts/validate.py` and a CI job that runs it before any release.
- GitHub Actions release workflow publishing the VSIX and skill archive.
- VS Code extension manifest bundling the skill for GitHub Copilot.
- GitHub Copilot instruction adapter and Antigravity installer.

### Fixed
- Reinstalling the Antigravity skill no longer nests a second copy inside the first.
- Copilot instruction adapter no longer references files that exist only in this repository.
- Skill description shortened to fit the claude.ai upload limit.
- Project links point to `RevvLabs/RepoAnalyzer`.

## [2.1.0]

### Changed
- **Caveman-terse chat prose.** All output (receipts, change plans, impact/status reports, free-form answers) drops articles, filler, and hedging for ~75% fewer words at zero technical loss. Exact-by-rule items are never compressed: `file:line`, code, commands, config keys, error strings, invariants, security warnings, blast-radius warnings, and the command footer stay verbatim. Complements the receipt rule — that cuts *what* prints, this cuts *how* it's phrased.
- **Token-frugal chat output.** Analysis now reports a ≤10-line receipt (identity, health, store location, token economy) instead of re-dumping the full knowledge graph into chat. New principle: the store is the deliverable, chat is a receipt — the graph on disk is never reprinted in the conversation. Ask for "the full breakdown here" to get the detailed in-chat summary.
- **Command footer printed once.** The "🧭 What you can do next" table prints only on the first build for a repo; `--update`/`--rebuild`/later runs print a single-line pointer instead.
- **Leaner first message.** Mode/prior-knowledge/next-step preamble collapsed from three lines to one.
- **Smaller index template.** The knowledge-index template now ships one worked Q&A example instead of six language-specific blocks, cutting context loaded during every build.
- Removed the "What I Can Answer Without Reading Code" filler from the report and `--status` output.
- **Graph-driven, size-scaled edits.** `--change` now reads the plan's raw material from the existing graph (file-index) and opens source only at verify-before-edit — no re-scan for facts already indexed. Plan output scales with blast radius: SURGICAL edits get a 2–4 line plan and proceed directly; WIDE/BREAKING get the full plan and a confirmation gate.

### Added
- `--help` — prints the command reference and stops, no analysis or graph required.
- **Output intensity levels** (`--verbosity lite|full|ultra`, default full) mirroring caveman, with the same carve-outs (code/file:line/keys/errors never abbreviated).
- **Caveman-compressed knowledge store.** The knowledge files — and the CLAUDE.md `## Repo Intelligence` section — are now written in caveman prose. Since `index.md` is re-read on every request, this cuts *input* tokens on every future recall, compounding over the store's lifetime (the caveman-compress idea applied to the graph). Carve-outs preserved: file:line, paths, symbols, keys, code, quoted errors stay exact.
- **Recall-savings metric** on the Token economy line: store size vs. the source-token size it maps (`~P% smaller than ~S-token source`), so the savings caveman-stats shows for output are visible here for recall.

[2.1.0]: https://github.com/RevvLabs/RepoAnalyzer/releases/tag/v2.1.0

## [2.0.0]

### Added
- Exact `file:line` symbol index with cross-references and change-propagation chains.
- `--change <intent>` verified, ordered edit planning with blast-radius classification and verify-before-edit.
- `--impact`, `--flow`, `--model`, and `--module` consume modes.
- Schema versioning (v2) plus store-integrity and validation gates.
- Incremental updates driven by `git diff`, and a `--status` freshness/coverage report.
- Monorepo support via multi-service stores under `.claude/repo-knowledge/<service>/`.
- One-time, narrowly scoped permission setup (read/search + write only to the knowledge store).

### Notes
- Knowledge graphs from before schema v2 should be regenerated with `/repo-analyze --rebuild`.

[2.0.0]: https://github.com/RevvLabs/RepoAnalyzer/releases/tag/v2.0.0
