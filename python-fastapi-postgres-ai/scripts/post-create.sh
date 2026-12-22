#!/usr/bin/env bash
set -euo pipefail

npm_global_prefix="${NPM_CONFIG_PREFIX:-/home/vscode/.npm-global}"

mkdir -p "${npm_global_prefix}"

npm install -g --prefix "${npm_global_prefix}" \
  @openai/codex \
  @anthropic-ai/claude-code

python --version
uv --version
node --version
npm --version
codex --version
claude --version

if [ -f pyproject.toml ]; then
  uv sync --frozen 2>/dev/null || uv sync
elif [ -f requirements.txt ]; then
  [ -d .venv ] || uv venv
  uv pip install -r requirements.txt
else
  cat <<'MESSAGE'
No pyproject.toml or requirements.txt found yet.

This devcontainer is ready for a FastAPI application with PostgreSQL.
Create project files in the workspace root, for example:

  uv init
  uv add fastapi "uvicorn[standard]" sqlalchemy[asyncio] asyncpg alembic

PostgreSQL is available through DATABASE_URL.
MESSAGE
fi
