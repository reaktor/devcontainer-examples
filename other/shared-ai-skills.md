# Shared AI Agent Skills

AI CLIs like Codex and Claude Code read "skills" (prompt snippets, agent instructions, project conventions) from tool-specific folders under the workspace, typically `.codex/skills` and `.claude/skills`.

Keeping one tracked folder in the repository and linking it into each tool's expected location means the whole team shares the same skills. Updating a skill is a normal commit, and every developer (and every AI CLI they use) picks up the change on the next pull.

## Layout

Pick one folder in the repository to hold the skills and commit it. For example:

```
your-repo/
├── skills/              # tracked: shared AI skills live here
├── .codex/              # not tracked: created in the container
│   └── skills -> ../skills
└── .claude/             # not tracked: created in the container
    └── skills -> ../skills
```

`skills/` is the canonical location and the only path that should be committed. `.codex/skills` and `.claude/skills` are symlinks created at container start.

Add the tool folders to `.gitignore` so the symlinks do not get tracked:

```
.codex/
.claude/
```

## Link the Folders During post-create

Add these lines to `post-create.sh` (or whichever lifecycle script the example uses), pointing the symlinks at the folder where the team has decided to keep the skills:

```sh
# Link project skills to canonical location for both tools
mkdir -p /workspace/.codex /workspace/.claude
rm -rf /workspace/.codex/skills /workspace/.claude/skills
ln -s /workspace/skills /workspace/.codex/skills
ln -s /workspace/skills /workspace/.claude/skills
```

Replace `/workspace/skills` with the actual path your repository uses. If the tracked folder is `agent-skills/` at the repo root, the symlink targets become `/workspace/agent-skills`. If the workspace mount uses a different path than `/workspace`, adjust both sides accordingly.

The `rm -rf` step is what makes the script safe to re-run. Without it, a second `ln -s` into an existing directory creates a nested symlink instead of replacing the old one.

## Why Symlinks Instead of Copies

- One source of truth: edits made through either CLI write back to the tracked folder, so improvements get committed instead of lost in a per-tool copy.
- Adding a new AI CLI is one extra symlink, not a new sync step.
- No drift between `.codex/skills` and `.claude/skills`.

## Notes

- Only the canonical folder (`skills/` in the example above) should be committed. The symlinks are created fresh on every container build.
- If a developer uses an AI CLI that this project does not link yet, they can add another `ln -s` line for that tool's expected path. The pattern is the same.
- User-specific or experimental skills that should not be shared belong in the user's own home directory inside the container, not in the tracked folder.
