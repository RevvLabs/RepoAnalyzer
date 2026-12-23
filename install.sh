#!/usr/bin/env bash
# RepoAnalyzer installer (macOS / Linux).
#
#   curl -fsSL https://raw.githubusercontent.com/RevvLabs/RepoAnalyzer/master/install.sh | bash
#   curl -fsSL .../install.sh | bash -s -- antigravity --workspace
#   curl -fsSL .../install.sh | bash -s -- --dir ~/.agents/skills     # any Agent Skills tool
#
# Targets: antigravity | claude | copilot | all. No target = every tool detected.
set -euo pipefail

REPO="RevvLabs/RepoAnalyzer"
PLUGIN="repo-analyze@repo-analyze"
TMP=""

say() { printf '%s\n' "$*"; }
die() { printf 'error: %s\n' "$*" >&2; exit 1; }
have() { command -v "$1" >/dev/null 2>&1; }

usage() {
  say "usage: install.sh [antigravity|claude|copilot|all] [--workspace]"
  say "       install.sh --dir <skills folder>"
  say "  --workspace   Antigravity only: install into ./.agents/skills instead of globally"
}

# Download the latest release asset whose name ends with $1; print its local path.
fetch_asset() {
  local suffix="$1" url
  url=$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" |
    grep -o "\"browser_download_url\": *\"[^\"]*${suffix}\"" |
    head -n 1 | cut -d'"' -f4) || true
  [ -n "$url" ] || die "no '$suffix' file in the latest release of $REPO (offline or GitHub rate limit?)"
  curl -fsSL "$url" -o "$TMP/${url##*/}"
  printf '%s' "$TMP/${url##*/}"
}

install_claude() {
  have claude || die "'claude' not found. Install Claude Code first: https://code.claude.com"
  say "==> Claude Code"
  # 'add' fails harmlessly when the marketplace is already registered.
  claude plugin marketplace add "$REPO" || true
  claude plugin marketplace update repo-analyze
  claude plugin install "$PLUGIN"
  claude plugin update "$PLUGIN"
}

install_copilot() {
  have code || die "'code' not found. In VS Code run: Shell Command: Install 'code' command in PATH"
  say "==> GitHub Copilot (VS Code)"
  local vsix
  vsix=$(fetch_asset ".vsix")
  code --install-extension "$vsix" --force
}

# Unpack the skill into $1/repo-analyze, replacing an older copy.
install_skill() {
  have unzip || die "'unzip' is required"
  local dest="$1" zip
  zip=$(fetch_asset ".zip")
  rm -rf "$TMP/skill"
  unzip -q "$zip" -d "$TMP/skill"
  [ -f "$TMP/skill/repo-analyze/SKILL.md" ] || die "unexpected archive layout"
  mkdir -p "$dest"
  rm -rf "$dest/repo-analyze"
  mv "$TMP/skill/repo-analyze" "$dest/repo-analyze"
  say "Installed to $dest/repo-analyze"
}

install_antigravity() {
  say "==> Antigravity"
  if [ "$WORKSPACE" = 1 ]; then
    install_skill "$PWD/.agents/skills"
  else
    install_skill "$HOME/.gemini/config/skills"
  fi
}

main() {
  local target="" dir="" arg
  WORKSPACE=0
  while [ $# -gt 0 ]; do
    arg="$1"
    case "$arg" in
      claude | copilot | antigravity | all) target="$arg" ;;
      --workspace) WORKSPACE=1 ;;
      --dir) [ $# -ge 2 ] || die "--dir needs a folder"; dir="$2"; shift ;;
      -h | --help) usage; return 0 ;;
      *) usage >&2; die "unknown argument: $arg" ;;
    esac
    shift
  done
  [ -z "$dir" ] || [ -z "$target" ] || die "use a target or --dir, not both"

  have curl || die "'curl' is required"
  TMP=$(mktemp -d)
  trap 'rm -rf "$TMP"' EXIT

  if [ -n "$dir" ]; then
    install_skill "$dir"
    say "Done. Restart your assistant, then ask it to analyze the repository."
    return 0
  fi

  case "$target" in
    claude) install_claude ;;
    copilot) install_copilot ;;
    antigravity) install_antigravity ;;
    all) install_claude; install_copilot; install_antigravity ;;
    "")
      local found=0
      if have claude; then install_claude; found=1; fi
      if have code; then install_copilot; found=1; fi
      if have agy || have antigravity || [ -d "$HOME/.gemini" ]; then install_antigravity; found=1; fi
      [ "$found" = 1 ] || die "no supported tool detected. Name one: claude, copilot or antigravity"
      ;;
  esac

  say "Done. Restart your assistant, then ask it to analyze the repository (or run /repo-analyze where supported)."
}

main "$@"
