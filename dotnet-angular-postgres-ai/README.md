# .NET Angular PostgreSQL AI

This example uses a custom `Dockerfile` and `docker-compose.yml` to provide a development container for a .NET backend, Angular TypeScript frontend, and PostgreSQL database.

It is based on a project devcontainer pattern, with project-specific mounts and skill wiring removed so the example stays portable.

## Included

- .NET SDK 10.0 from `mcr.microsoft.com/dotnet/sdk:10.0`
- Debian 12 devcontainer base image with the `vscode` user
- Node.js 24.24.0 LTS installed from nodejs.org
- Yarn Classic 1.22.22 through Corepack
- Angular CLI installed globally
- PostgreSQL 17 in a separate Compose service
- PostgreSQL credentials for local development:
  - database: `app`
  - username: `postgres`
  - password: `postgres`
  - host from the app container: `postgres`
  - connection string: `postgresql://postgres:postgres@postgres:5432/app`
  - .NET connection string: `Host=postgres;Port=5432;Database=app;Username=postgres;Password=postgres`
- Tooling packages:
  - Docker CLI with the Compose and Buildx plugins (no Docker daemon is connected by default)
  - OpenSSH client
  - PostgreSQL client tools
  - `bubblewrap`
  - `protobuf-compiler`
  - Python 3
  - `ripgrep`
- AI tools:
  - Codex VS Code extension: `openai.chatgpt`
  - Claude Code VS Code extension: `Anthropic.claude-code`
  - Codex CLI: `@openai/codex`, installed by `scripts/post-create.sh`
  - Claude Code CLI: `@anthropic-ai/claude-code`, installed by `scripts/post-create.sh`
- MSBuild node reuse, the MSBuild server, and the shared compiler are disabled so idle build processes do not stay in memory. Remove those variables from the `Dockerfile` if you prefer faster repeated builds.
- VS Code is configured to use `/bin/zsh` as the integrated terminal profile.

## Files

- `devcontainer.json`: devcontainer configuration, VS Code customizations, and lifecycle commands
- `Dockerfile`: app container image with .NET, Node, Angular, and PostgreSQL client tools
- `docker-compose.yml`: app container plus PostgreSQL service
- `scripts/post-create.sh`: installs AI CLIs and prints installed tool versions
- `scripts/post-start.sh`: prepares a basic SSH directory and verifies PostgreSQL connectivity

There is no `initializeCommand` script in this example because no host-side setup is required.

## Use

Copy all files from this folder into a target repository's `.devcontainer/` folder, then rebuild or reopen the project in a devcontainer-compatible editor.

The workspace is mounted at `/workspace`. The devcontainer does not create backend or frontend source code automatically, so it is safe to copy into an existing repository.

For a new project, create the application files after the container starts. Example commands:

```sh
dotnet new webapi -o backend
ng new frontend --routing --style scss
```

Both AI CLIs require authentication before use:

```sh
codex
claude
```

The PostgreSQL service stores data in the named Compose volume `postgres-data`. Remove that volume if you need to reset the local database.
