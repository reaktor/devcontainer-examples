#!/usr/bin/env bash
set -euo pipefail

workspace="${WORKSPACE_FOLDER:-/workspace}"

echo "[post-start] start"

pg_host="${PGHOST:-postgres}"
pg_port="${PGPORT:-5432}"
pg_user="${PGUSER:-postgres}"
pg_database="${PGDATABASE:-app}"
database_url="${DATABASE_URL:-postgresql://${pg_user}:${PGPASSWORD:-postgres}@${pg_host}:${pg_port}/${pg_database}}"

mkdir -p "${HOME}/.ssh"
chmod 700 "${HOME}/.ssh"
touch "${HOME}/.ssh/known_hosts"
chmod 600 "${HOME}/.ssh/known_hosts"

for attempt in $(seq 1 30); do
  if pg_isready -h "${pg_host}" -p "${pg_port}" -U "${pg_user}" -d "${pg_database}" >/dev/null 2>&1; then
    psql "${database_url}" -c "select 1;" >/dev/null
    echo "PostgreSQL is ready at ${pg_host}:${pg_port}/${pg_database}."
    echo "[post-start] done"
    exit 0
  fi

  echo "Waiting for PostgreSQL (${attempt}/30)..."
  sleep 2
done

echo "PostgreSQL did not become ready in time." >&2
exit 1
