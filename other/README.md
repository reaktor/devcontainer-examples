# Other Know-How

This folder contains practical notes for getting common devcontainer-related tasks working.

These files are not complete devcontainer examples. They are small instructions that can be applied after copying one of the example folders into a real project.

## Topics

- [AI CLI authentication](ai-cli-authentication.md): how to sign in to Codex CLI and Claude Code CLI inside a devcontainer.
- [AI access to Docker](ai-docker-host-access.md): how to give tools in a devcontainer an inner Docker daemon, the host daemon, or both, and what security risk each creates.
- [Devcontainer users and remoteUser](devcontainer-users.md): how to choose the container user, why `vscode` is common, and why running as root should be avoided.
- [Devcontainer rebuilds](devcontainer-rebuilds.md): when to rebuild, when to reopen, and what changed files usually require.
- [Environment and secrets](environment-and-secrets.md): how to choose where environment variables belong, how to forward a secret from the host, and how to avoid committing secrets.
- [Features vs Dockerfile](features-vs-dockerfile.md): when to use devcontainer Features, a Dockerfile, or lifecycle scripts.
- [IDE compatibility](ide-compatibility.md): how devcontainers work with JetBrains IDEs, GitHub Codespaces, Cursor, and Zed, and how to use IDE-specific customizations.
- [Terminal / no IDE](terminal-no-ide.md): how to use the Dev Container CLI to start a devcontainer and get a shell without an IDE, including Neovim setup.
- [Lifecycle script logs](lifecycle-script-logs.md): how to write post-create and post-start logs that make devcontainer startup failures easier to debug.
- [Ports and services](ports-and-services.md): how to expose app ports and connect to Compose services from inside a container.
- [Resetting Compose state](resetting-compose-state.md): how to reset local PostgreSQL, Redis, and cache volumes created by examples.
- [SSH, Git, and GitHub](ssh-git-and-github.md): how to use the forwarded host SSH agent for GitHub access from inside a devcontainer.
- [Shared AI agent skills](shared-ai-skills.md): how to keep one tracked folder of skills in `.agents/skills/`, and which AI CLIs need a symlink to it.
- [Troubleshooting startup](troubleshooting-startup.md): what to check when a devcontainer fails to build, start, attach, or connect to services.
- [Workspace mounts and permissions](workspace-mounts-and-permissions.md): how workspace bind mounts, named volumes, cache paths, and file ownership interact.

## Adding Notes

Keep each file focused on one task or problem. Prefer commands that work after a user copies an example folder into `.devcontainer/` at the root of a target repository.
