#!/usr/bin/env bash
set -euo pipefail

npm_global_prefix="${NPM_CONFIG_PREFIX:-/home/node/.npm-global}"
npm_cache="${NPM_CONFIG_CACHE:-/home/node/.npm-cache}"

mkdir -p "${npm_global_prefix}" "${npm_cache}" /workspace/.next/cache
export PATH="${npm_global_prefix}/bin:${PATH}"

npm install -g --prefix "${npm_global_prefix}" \
  @openai/codex \
  @anthropic-ai/claude-code

node --version
npm --version
codex --version
claude --version

if [ ! -f package.json ]; then
  cat <<'MESSAGE'
No package.json found yet.

This devcontainer is ready for a full-stack Next.js app with PostgreSQL,
Redis, persisted npm cache, persisted Next.js build cache, and AI tools.

For a new app, create the project files in the workspace root or in a
subdirectory, for example:

  npx create-next-app@latest web --ts --eslint --tailwind --app --src-dir
  cd web
  npm install pg ioredis

Services are available through DATABASE_URL and REDIS_URL.
MESSAGE
fi
