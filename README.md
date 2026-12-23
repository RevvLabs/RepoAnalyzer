<div align="center">

<img src="assets/header.svg" alt="RepoAnalyzer: give every AI assistant a map of your codebase" width="100%">

<br>

[![Release](https://img.shields.io/badge/release-3.0.0-3ecf8e?style=flat-square)](https://github.com/RevvLabs/RepoAnalyzer/releases/latest)
[![License](https://img.shields.io/badge/license-MIT-3ecf8e?style=flat-square)](LICENSE)
![Claude Code](https://img.shields.io/badge/Claude%20Code-d97757?style=flat-square&logo=claude&logoColor=white)
![GitHub Copilot](https://img.shields.io/badge/GitHub%20Copilot-24292f?style=flat-square&logo=githubcopilot&logoColor=white)
![Antigravity](https://img.shields.io/badge/Antigravity-1a73e8?style=flat-square&logo=google&logoColor=white)

**[Website](https://repo-analyzer.revvlabs.in)** &nbsp;·&nbsp; **[Features](#features)** &nbsp;·&nbsp; **[Install](#install)** &nbsp;·&nbsp; **[Use](#use)** &nbsp;·&nbsp; **[Uninstall](#uninstall)**

</div>

<br>

**RepoAnalyzer writes a map of your codebase** to a plain-Markdown folder, `repo-knowledge/`. Your AI assistant reads the map first and opens source only when it needs to.

<a name="features"></a>
<br>

<img src="assets/section-features.svg" alt="Features" width="100%">

<table>
<tr>
<td width="50%" valign="top"><b>Codebase map</b><br>Architecture, routes, data models, dependencies, flows and config in one folder.</td>
<td width="50%" valign="top"><b>Symbol index</b><br>Where things are defined and used, as <code>file:line</code>.</td>
</tr>
<tr>
<td width="50%" valign="top"><b>Change planning</b><br>An ordered edit list with blast radius. Lines are checked again before editing.</td>
<td width="50%" valign="top"><b>Impact and flow tracing</b><br>See what a change touches, or follow a request end to end.</td>
</tr>
<tr>
<td width="50%" valign="top"><b>Incremental updates</b><br>Revisits only what changed, including uncommitted and new files.</td>
<td width="50%" valign="top"><b>Invariants</b><br>Records the rules an edit must not break.</td>
</tr>
<tr>
<td width="50%" valign="top"><b>Any assistant</b><br>Plain Markdown that works with or without this tool.</td>
<td width="50%" valign="top"><b>Safe by default</b><br>Writes only its own folder. Secret values are never stored.</td>
</tr>
<tr>
<td width="50%" valign="top"><b>Many project types</b><br>Apps, libraries, docs, infrastructure, data and monorepos.</td>
<td width="50%" valign="top"><b>Short replies</b><br>Answer first, with <code>lite</code>, <code>full</code> and <code>ultra</code> levels.</td>
</tr>
</table>

<a name="install"></a>
<br>

<img src="assets/section-install.svg" alt="Install" width="100%">

**macOS / Linux**

```bash
curl -fsSL https://raw.githubusercontent.com/RevvLabs/RepoAnalyzer/master/install.sh | bash
```

**Windows (PowerShell)**

```powershell
irm https://raw.githubusercontent.com/RevvLabs/RepoAnalyzer/master/install.ps1 | iex
```

It installs into Claude Code, VS Code (Copilot) and Antigravity, whichever you have. Restart the tool afterwards.

<details>
<summary>Choose one tool, or install another way</summary>

<br>

| Target | Add to the macOS / Linux command | Set first on Windows |
|---|---|---|
| Claude Code | `-s -- claude` | `$env:REPOANALYZER_TARGET = 'claude'` |
| GitHub Copilot | `-s -- copilot` | `$env:REPOANALYZER_TARGET = 'copilot'` |
| Antigravity | `-s -- antigravity` | `$env:REPOANALYZER_TARGET = 'antigravity'` |
| Any Agent Skills folder | `-s -- --dir <folder>` | `$env:REPOANALYZER_DIR = '<folder>'` |

- **Claude CLI:** `claude plugin install repo-analyze --marketplace RevvLabs/RepoAnalyzer`
- **VS Code:** download the `.vsix` from the [latest release](https://github.com/RevvLabs/RepoAnalyzer/releases/latest), then **Extensions → ... → Install from VSIX**.
- **Claude web or desktop:** upload the release `.zip` under **Customize → Skills**.
- **GitHub-hosted Copilot:** copy [this instructions file](adapters/github-copilot/repo-analyze.instructions.md) into `.github/instructions/`.

</details>

<a name="use"></a>
<br>

<img src="assets/section-use.svg" alt="Use" width="100%">

Open any repository and ask:

```text
Analyze this repository.
```

Then keep asking in plain language, or use a command where your tool supports it:

| Ask | Command |
|---|---|
| Analyze this repository | `/repo-analyze` |
| Analyze the project in another folder | `/repo-analyze <path>` |
| Plan how to add rate limiting | `/repo-analyze --change "add rate limiting"` |
| What breaks if I change `User`? | `/repo-analyze --impact User` |
| Trace the login flow | `/repo-analyze --flow login` |
| Explain the `Order` model | `/repo-analyze --model Order` |
| Explain the billing module | `/repo-analyze --module billing` |
| Update the repo knowledge | `/repo-analyze --update` |
| Rebuild it from scratch | `/repo-analyze --rebuild` |
| Is the map current? | `/repo-analyze --status` |
| Show all commands | `/repo-analyze --help` |
| Be briefer or fuller | add `--verbosity lite\|full\|ultra` |

<a name="what-you-get"></a>
<br>

<img src="assets/section-output.svg" alt="What you get" width="100%">

<img src="assets/how-it-works.svg" alt="Your source files become a repo-knowledge folder that any AI assistant can read" width="100%">

```text
repo-knowledge/
├── index.md          start here: quick answers and rules not to break
├── architecture.md   stack, startup, data, auth
├── file-index.md     where each symbol lives (file:line)
└── …                 routes, data model, dependencies, flows, config
```

Commit the folder to share it. It pays off most on larger codebases; on a tiny project the map can be bigger than the code.

<a name="uninstall"></a>
<br>

<img src="assets/section-uninstall.svg" alt="Uninstall" width="100%">

| Tool | Command |
|---|---|
| Claude Code | `claude plugin uninstall repo-analyze@repo-analyze` |
| GitHub Copilot | `code --uninstall-extension justnixx.repoanalyzer-copilot` |
| Antigravity | delete `~/.gemini/config/skills/repo-analyze` (or `.agents/skills/repo-analyze`) |
| Other skills folder | delete the `repo-analyze` folder inside it |
| Claude web or desktop | remove `repo-analyze` under **Customize → Skills** |

Your `repo-knowledge/` folder is kept.

<img src="assets/divider.svg" alt="" width="100%">

<div align="center">

[Contributing](CONTRIBUTING.md) &nbsp;·&nbsp; [Changelog](CHANGELOG.md) &nbsp;·&nbsp; [MIT License](LICENSE)

</div>
