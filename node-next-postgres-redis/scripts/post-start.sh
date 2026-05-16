#!/usr/bin/env bash
set -euo pipefail

pg_host="${PGHOST:-postgres}"
pg_port="${PGPORT:-5432}"
pg_user="${PGUSER:-postgres}"
pg_database="${PGDATABASE:-app}"
database_url="${DATABASE_URL:-postgresql://${pg_user}:${PGPASSWORD:-postgres}@${pg_host}:${pg_port}/${pg_database}}"
redis_host="${REDIS_HOST:-redis}"
redis_port="${REDIS_PORT:-6379}"

for attempt in $(seq 1 30); do
  if pg_isready -h "${pg_host}" -p "${pg_port}" -U "${pg_user}" -d "${pg_database}" >/dev/null 2>&1; then
    psql "${database_url}" -c "select 1;" >/dev/null
    echo "PostgreSQL is ready at ${pg_host}:${pg_port}/${pg_database}."
    break
  fi

  if [ "${attempt}" -eq 30 ]; then
    echo "PostgreSQL did not become ready in time." >&2
    exit 1
  fi

  echo "Waiting for PostgreSQL (${attempt}/30)..."
  sleep 2
done

for attempt in $(seq 1 30); do
  if [ "$(redis-cli -h "${redis_host}" -p "${redis_port}" ping 2>/dev/null)" = "PONG" ]; then
    echo "Redis is ready at ${redis_host}:${redis_port}."
    exit 0
  fi

  if [ "${attempt}" -eq 30 ]; then
    echo "Redis did not become ready in time." >&2
    exit 1
  fi

  echo "Waiting for Redis (${attempt}/30)..."
  sleep 2
done
