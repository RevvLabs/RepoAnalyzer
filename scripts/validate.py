#!/usr/bin/env python3
"""Release checks for RepoAnalyzer. Run from anywhere: python3 scripts/validate.py"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SKILL = ROOT / "plugins/repo-analyze/skills/repo-analyze"
errors = []


def load(path):
    return json.loads((ROOT / path).read_text(encoding="utf-8"))


versions = {
    "package.json": load("package.json")["version"],
    "plugin.json": load("plugins/repo-analyze/.claude-plugin/plugin.json")["version"],
    "marketplace.json": load(".claude-plugin/marketplace.json")["plugins"][0]["version"],
}
if len(set(versions.values())) != 1:
    errors.append(f"version mismatch: {versions}")
if f"## [{versions['package.json']}]" not in (ROOT / "CHANGELOG.md").read_text(encoding="utf-8"):
    errors.append(f"CHANGELOG.md has no entry for {versions['package.json']}")

skill_text = (SKILL / "SKILL.md").read_text(encoding="utf-8")
match = re.search(r"^description: (.+)$", skill_text, re.M)
if not match or len(match.group(1)) > 200:
    errors.append("SKILL.md description missing or over 200 characters (claude.ai upload limit)")

for doc in SKILL.rglob("*.md"):
    text = doc.read_text(encoding="utf-8")
    name = doc.relative_to(SKILL).as_posix()
    for ref in re.findall(r"\b(?:workflows|references|templates)/[\w-]+\.md", text):
        if not (SKILL / ref).is_file():
            errors.append(f"{name}: points to missing file {ref}")
    if ".claude/repo-knowledge" in text and name not in ("SKILL.md", "references/migration.md"):
        errors.append(f"{name}: uses the legacy store path")

for doc in ROOT.rglob("*.md"):
    if ".git" in doc.parts or "node_modules" in doc.parts:
        continue
    prose = re.sub(r"```.*?```|`[^`\n]*`", "", doc.read_text(encoding="utf-8"), flags=re.S)
    for link in re.findall(r"\]\(([^)#\s]+)(?:#[^)]*)?\)", prose):
        if "://" not in link and not link.startswith("mailto:") and not (doc.parent / link).exists():
            errors.append(f"{doc.relative_to(ROOT)}: broken link {link}")

if errors:
    print("\n".join(errors), file=sys.stderr)
    sys.exit(1)
print(f"OK: version {versions['package.json']}")
