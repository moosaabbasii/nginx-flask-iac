#!/usr/bin/env bash
set -euo pipefail

url=http://127.0.0.1:8080/health
body=$(curl --fail --silent --show-error --max-time 5 \
  --retry 5 --retry-delay 1 --retry-connrefused "$url")

printf '%s\n' "$body"
if ! grep -Eq '"service"[[:space:]]*:[[:space:]]*"flask"' <<< "$body" ||
   ! grep -Eq '"status"[[:space:]]*:[[:space:]]*"ok"' <<< "$body"; then
  printf 'FAIL: expected Flask to report a healthy status through Nginx.\n' >&2
  exit 1
fi

printf 'PASS: Nginx reached the Flask health endpoint.\n'
