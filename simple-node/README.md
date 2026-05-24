# Simple Node

This example uses a single `devcontainer.json` file with the official Node.js LTS Docker image.

## Included

- Node.js 24 LTS on Debian Bookworm slim: `node:24-bookworm-slim`
- Git through the official devcontainer Git feature
- VS Code extensions:
  - Codex - OpenAI's coding agent: `openai.chatgpt`
  - Claude Code for VS Code: `Anthropic.claude-code`

## Use

Copy `devcontainer.json` into a target repository's `.devcontainer/` folder, then rebuild or reopen the project in a devcontainer-compatible editor.

Use this example when a project needs a small Node.js development container without custom image build steps. This is a good starting point for customizing devcontainers to your liking if you're building working on a Node-centric project.
