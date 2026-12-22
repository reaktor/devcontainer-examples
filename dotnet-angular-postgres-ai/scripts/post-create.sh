#!/usr/bin/env bash
set -euo pipefail

workspace="${WORKSPACE_FOLDER:-/workspace}"
npm_global_prefix="${NPM_CONFIG_PREFIX:-/home/vscode/.npm-global}"

echo "[post-create] start"

# Installed here because a cached image layer would keep an old CLI version.
npm install -g --prefix "${npm_global_prefix}" \
  @openai/codex \
  @anthropic-ai/claude-code

dotnet --info
node --version
npm --version
yarn --version
ng version
codex --version
claude --version

if [ ! -f "${workspace}/package.json" ] && ! find "${workspace}" -maxdepth 2 -name "*.sln" -print -quit | grep -q .; then
  cat <<'MESSAGE'
No .NET solution or package.json was found yet.

This devcontainer is ready for a .NET backend, Angular frontend, and PostgreSQL.
Create project files in the workspace root, for example:

  dotnet new webapi -o backend
  ng new frontend --routing --style scss

PostgreSQL is available through ConnectionStrings__DefaultConnection and DATABASE_URL.
MESSAGE
fi

echo "[post-create] done"
