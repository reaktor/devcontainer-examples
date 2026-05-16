# Node Next.js PostgreSQL Redis AI

This example uses a custom `Dockerfile` and `docker-compose.yml` to provide a Node.js development container for a full-stack Next.js app with PostgreSQL and Redis.

It is intended as a starting point for repositories that use Next.js for both frontend and backend routes, PostgreSQL for durable data, Redis for cache, queues, sessions, or rate limiting, and AI coding tools in both the editor and terminal.

## Included

- Node.js 24 LTS on Debian Bookworm slim, built through `Dockerfile`
- Git, OpenSSH client, PostgreSQL client tools, Redis CLI tools, and Corepack
- PostgreSQL 17 in a separate Compose service
- Redis 7 in a separate Compose service with append-only persistence enabled
- Persisted developer cache volumes:
  - `npm-cache` mounted at `/home/node/.npm-cache`
  - `next-cache` mounted at `/workspace/.next/cache`
- PostgreSQL credentials for local development:
  - database: `app`
  - username: `postgres`
  - password: `postgres`
  - host from the app container: `postgres`
  - connection string: `postgresql://postgres:postgres@postgres:5432/app`
- Redis connection settings for local development:
  - host from the app container: `redis`
  - port: `6379`
  - connection string: `redis://redis:6379`
- VS Code extensions:
  - Codex - OpenAI's coding agent: `openai.chatgpt`
  - Claude Code for VS Code: `Anthropic.claude-code`
  - ESLint, Prettier, Tailwind CSS, Prisma, and SQLTools PostgreSQL support
- CLIs installed by `scripts/post-create.sh`:
  - Codex CLI: `@openai/codex`
  - Claude Code CLI: `@anthropic-ai/claude-code`
- Startup readiness checks for PostgreSQL and Redis through `scripts/post-start.sh`

## Files

- `devcontainer.json`: devcontainer configuration, VS Code customizations, environment variables, and lifecycle commands
- `Dockerfile`: app container image with Node, database client tools, Redis client tools, and cache directories
- `docker-compose.yml`: app container plus PostgreSQL and Redis services
- `scripts/post-create.sh`: installs AI CLIs after the container is created
- `scripts/post-start.sh`: waits for PostgreSQL and Redis and verifies both connections

## Use

Copy all files from this folder into a target repository's `.devcontainer/` folder, then rebuild or reopen the project in a devcontainer-compatible editor.

The workspace itself is mounted at `/workspace`. The devcontainer does not create Next.js source code automatically, so it is safe to copy into an existing repository.

For a new project, create the application files after the container starts. Example commands:

```sh
npx create-next-app@latest web --ts --eslint --tailwind --app --src-dir
cd web
npm install pg ioredis
```

If the Next.js app lives at the workspace root, the `next-cache` volume persists `.next/cache` across container rebuilds. If the app lives in a subdirectory, either remove the `next-cache` volume or adjust the mount path in `docker-compose.yml`.

Both AI CLIs require authentication before use:

```sh
codex
claude
```

The PostgreSQL service stores data in the named Compose volume `postgres-data`. The Redis service stores data in `redis-data`. Remove those volumes if you need to reset local service state.
