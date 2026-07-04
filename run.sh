#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

HOST="${HOST:-127.0.0.1}"
PORT="${PORT:-8000}"
URL="http://${HOST}:${PORT}/index.html"

if [ ! -f "index.html" ]; then
  echo "index.html not found in $(pwd)"
  exit 1
fi

if command -v python3 >/dev/null 2>&1; then
  PYTHON_BIN="python3"
elif command -v python >/dev/null 2>&1; then
  PYTHON_BIN="python"
else
  echo "Python is required to run the local preview server."
  exit 1
fi

echo "Starting personal card preview..."
echo "URL: ${URL}"
echo "Press Ctrl+C to stop."

if command -v xdg-open >/dev/null 2>&1; then
  (sleep 1 && xdg-open "${URL}" >/dev/null 2>&1) &
elif command -v open >/dev/null 2>&1; then
  (sleep 1 && open "${URL}" >/dev/null 2>&1) &
elif command -v cmd.exe >/dev/null 2>&1; then
  (sleep 1 && cmd.exe /c start "" "${URL}" >/dev/null 2>&1) &
fi

"${PYTHON_BIN}" -m http.server "${PORT}" --bind "${HOST}"
