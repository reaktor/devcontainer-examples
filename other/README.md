# Other Know-How

This folder contains practical notes for getting common devcontainer-related tasks working.

These files are not complete devcontainer examples. They are small instructions that can be applied after copying one of the example folders into a real project.

## Topics

- [AI CLI authentication](ai-cli-authentication.md): how to sign in to Codex CLI and Claude Code CLI inside a devcontainer.
- [AI access to host Docker](ai-docker-host-access.md): how to let tools in a devcontainer use the host Docker daemon, and what security risk that creates.
- [Devcontainer users and remoteUser](devcontainer-users.md): how to choose the container user, why `vscode` is common, and why running as root should be avoided.
- [Devcontainer rebuilds](devcontainer-rebuilds.md): when to rebuild, when to reopen, and what changed files usually require.
- [Lifecycle script logs](lifecycle-script-logs.md): how to write post-create and post-start logs that make devcontainer startup failures easier to debug.
- [Ports and services](ports-and-services.md): how to expose app ports and connect to Compose services from inside a container.
- [Resetting Compose state](resetting-compose-state.md): how to reset local PostgreSQL, Redis, and cache volumes created by examples.
- [Shared AI agent skills](shared-ai-skills.md): how to keep one tracked folder of skills and symlink it into each AI CLI so the whole team shares them.

## Adding Notes

Keep each file focused on one task or problem. Prefer commands that work after a user copies an example folder into `.devcontainer/` at the root of a target repository.
