# Node AI CLI

This example uses a single `devcontainer.json` file with the official Node.js LTS Docker image. It does not use a `Dockerfile`.

It extends the simple Node setup by installing both AI coding CLIs during container creation.

## Included

- Node.js 24 LTS on Debian Bookworm slim: `node:24-bookworm-slim`
- Git through the official devcontainer Git feature
- VS Code extensions:
  - Codex - OpenAI's coding agent: `openai.chatgpt`
  - Claude Code for VS Code: `Anthropic.claude-code`
- CLIs installed by `postCreateCommand`:
  - Codex CLI: `@openai/codex`
  - Claude Code CLI: `@anthropic-ai/claude-code`

## Use

Copy `devcontainer.json` into a target repository's `.devcontainer/` folder, then rebuild or reopen the project in a devcontainer-compatible editor.

The CLIs are installed into `/home/node/.npm-global` for the non-root `node` user. The example adds that directory to `PATH` for VS Code remote sessions and terminals.

Use this example when a Node.js project should have both the VS Code extensions and terminal commands available:

```sh
codex
claude
```

Both tools require authentication before use.
