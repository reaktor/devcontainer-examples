#!/usr/bin/env bash
set -euo pipefail

npm_global_prefix="${NPM_CONFIG_PREFIX:-/home/node/.npm-global}"

mkdir -p "${npm_global_prefix}"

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

This devcontainer is ready for a Node TypeScript backend, a React frontend,
and PostgreSQL. Create project files in the workspace root, for example:

  npm create vite@latest frontend -- --template react-ts
  mkdir backend && cd backend && npm init -y

PostgreSQL is available through DATABASE_URL.
MESSAGE
fi
