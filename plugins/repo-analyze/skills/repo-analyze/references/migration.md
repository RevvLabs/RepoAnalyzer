<overview>
Move a store from the legacy location `.claude/repo-knowledge/` to `repo-knowledge/`. No re-analysis needed.
</overview>

<procedure>
1. Confirm `repo-knowledge/` does not exist. If both exist, do not merge or delete: use `repo-knowledge/`, and tell the user the legacy folder is still there.
2. Move the whole directory, keeping history when tracked:
   - tracked in git: `git mv .claude/repo-knowledge repo-knowledge`
   - otherwise: `mv .claude/repo-knowledge repo-knowledge`
3. Inside the moved files, replace `.claude/repo-knowledge` with `repo-knowledge`.
4. Write `repo-knowledge/README.md` from templates/store-readme.md.
5. In index.md set `Schema version: 3`.
6. If `.claude/` is now empty, remove it (`rmdir .claude`); otherwise leave it and everything in it alone. If `CLAUDE.md` has a `## Repo Intelligence` section or `.gitignore` names the old path, tell the user and offer to update it; change nothing without a yes.
7. Add one line to the reply: `Moved store: .claude/repo-knowledge/ → repo-knowledge/.`
</procedure>
