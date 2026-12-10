#!/usr/bin/env bash
# Build entry point. Output: dist/  (static files; the server team serves them and forwards /api and /auth to the backend)
set -e
cd "$(dirname "$0")"
npm ci
npm run build
echo "built -> $(pwd)/dist"
