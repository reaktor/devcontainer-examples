# Shared AI Agent Skills

AI CLIs like Codex and Claude Code read "skills" (prompt snippets, agent instructions, project conventions) from folders under the workspace.

Several tools read `.agents/skills/` directly. Claude Code reads `.claude/skills/`, so it needs a symlink.

| Tool | Reads `.agents/skills/` | Documentation |
| --- | --- | --- |
| Codex | Yes | [Codex skills](https://learn.chatgpt.com/docs/build-skills) |
| Gemini CLI | Yes | [Gemini CLI skills](https://geminicli.com/docs/cli/skills/) |
| GitHub Copilot | Yes | [Copilot agent skills](https://docs.github.com/en/copilot/concepts/agents/about-agent-skills) |
| Claude Code | No, uses `.claude/skills/` | [Claude Code skills](https://code.claude.com/docs/en/skills) |

For any other tool, check its documentation before adding a symlink.

Keeping one tracked folder in the repository means the whole team shares the same skills. Updating a skill is a normal commit, and every developer (and every AI CLI they use) picks up the change on the next pull.

## Layout

Commit the skills in `.agents/skills/`:

```
your-repo/
├── .agents/
│   └── skills/          # tracked: shared AI skills live here
└── .claude/
    └── skills           # not tracked: symlink to .agents/skills
```

`.agents/skills/` is the canonical location. `post-create.sh` creates the `.claude/skills` symlink.

Ignore the contents of the tool folders in `.gitignore`, then allow the shared configuration files your team wants to commit:

```
.codex/*
!.codex/config.toml
.claude/*
!.claude/settings.json
```

Use `.codex/*` instead of `.codex/`. Git cannot re-include a file when its parent directory is ignored. Keep `.claude/settings.local.json` ignored because it holds personal settings.

## Link the Folder During post-create

Add these lines to `post-create.sh` (or whichever lifecycle script the example uses):

```sh
# Claude Code does not read .agents/skills, so link it
mkdir -p /workspace/.claude
rm -rf /workspace/.claude/skills
ln -s /workspace/.agents/skills /workspace/.claude/skills
```

If the workspace mount uses a different path than `/workspace`, adjust both sides of the symlink. Before the first run, move any skills that already exist in `.claude/skills` to `.agents/skills`, because the script deletes that folder.

If an older setup created a `.codex/skills` symlink, remove it. Codex finds the same skills in `.agents/skills/`.

The `rm -rf` step is what makes the script safe to re-run. Without it, a second `ln -s` into an existing directory creates a nested symlink instead of replacing the old one.

## Why a Symlink Instead of a Copy

- One source of truth: edits made through any CLI write back to the tracked folder, so improvements get committed instead of lost in a per-tool copy.
- Adding a tool that does not read `.agents/skills/` is one extra symlink, not a new sync step.
- No drift between `.agents/skills` and `.claude/skills`.

## Notes

- Commit the skills only in the canonical folder (`.agents/skills/`). The symlink is recreated every time the container is created.
- If a developer uses an AI CLI that reads neither folder, they can add another `ln -s` line for that tool's expected path. The pattern is the same.
- User-specific or experimental skills that should not be shared belong in the user's own home directory inside the container, not in the tracked folder.
