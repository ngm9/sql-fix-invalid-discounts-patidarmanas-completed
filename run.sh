#!/usr/bin/env bash
set -e

docker-compose up -d

echo 'Waiting for PostgreSQL to be ready...'
RETRIES=30
until docker-compose exec -T postgres psql -U utkrusht_user -d utkrusht_db -c 'SELECT 1;' >/dev/null 2>&1; do
  RETRIES=$((RETRIES - 1))
  if [ $RETRIES -le 0 ]; then
    echo 'PostgreSQL did not become ready in time.'
    exit 1
  fi
  sleep 2
done

echo 'PostgreSQL is ready.'
