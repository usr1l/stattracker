#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
BACKEND_HEALTH_URL="${BACKEND_HEALTH_URL:-http://127.0.0.1:5001/health}"
BACKEND_STARTUP_TIMEOUT_SECONDS="${BACKEND_STARTUP_TIMEOUT_SECONDS:-60}"

start_time="$(date +%s)"
echo "Waiting for backend at ${BACKEND_HEALTH_URL}..."

until curl -fsS "${BACKEND_HEALTH_URL}" >/dev/null 2>&1; do
  now="$(date +%s)"
  elapsed="$((now - start_time))"
  if (( elapsed >= BACKEND_STARTUP_TIMEOUT_SECONDS )); then
    echo "Backend did not become ready within ${BACKEND_STARTUP_TIMEOUT_SECONDS}s." >&2
    exit 1
  fi
  sleep 1
done

echo "Backend is ready. Starting frontend dev server."
cd "${PROJECT_ROOT}/frontend"
exec npm run dev
