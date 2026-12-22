# Contents

This file lists the devcontainer examples currently available in this repository.

Each folder contains one devcontainer setup. The folders show different options, tradeoffs, or tool combinations.

## Current Examples

- `simple-node`: a minimal Node.js LTS setup using only `devcontainer.json`, with VS Code extensions for Codex and Claude Code.
- `node-ai-cli`: a minimal Node.js LTS setup using only `devcontainer.json`, with VS Code extensions and terminal CLIs for Codex and Claude Code.
- `node-react-postgres-ai`: a Node.js LTS setup using a `Dockerfile` and `docker-compose.yml`, with PostgreSQL, React/TypeScript-oriented editor tooling, and AI tools as extensions and CLIs.
- `node-next-postgres-redis`: a full-stack Next.js setup using a `Dockerfile` and `docker-compose.yml`, with PostgreSQL, Redis, persisted npm and Next.js caches, and AI tools as extensions and CLIs.
- `dotnet-angular-postgres-ai`: a .NET 10, Angular, and PostgreSQL setup using a `Dockerfile` and `docker-compose.yml`, with AI tools as extensions and CLIs.
- `python-fastapi-postgres-ai`: a Python 3.12 and PostgreSQL setup using a `Dockerfile` and `docker-compose.yml`, with uv, FastAPI-oriented editor tooling, and AI tools as extensions and CLIs.

## Example Folder Shape

A typical example folder may contain files such as:

- `devcontainer.json`
- `Dockerfile`
- `docker-compose.yml`
- supporting scripts or configuration files

The exact files depend on the example.

## Other Know-How

The [other/](other/README.md) folder contains practical notes that are not complete examples. Topics include AI CLI authentication, AI access to Docker, devcontainer users, environment variables and secrets, rebuild behavior, Features versus Dockerfiles, lifecycle script logs, port forwarding, service connections, shared AI skills, SSH and GitHub access, troubleshooting startup, workspace mounts and permissions, and resetting Compose state.
