#!/usr/bin/env bash
# The build entry point for auto-deploy. Output: dist/  (static files; serve behind nginx, see deploy/nginx.conf.template)
set -e
cd "$(dirname "$0")"
npm ci
npm run build
echo "built -> $(pwd)/dist"
