#!/bin/bash
# scripts/check.sh
# Runs on a fresh clone in Ubuntu. Starts no services (Kromacut is a frontend app).
# Exits non-zero if any check fails.

set -euo pipefail

cd "$(dirname "$0")/.."

echo "==> Installing dependencies from a fresh clone"
npm ci

echo "==> Running lint"
npm run lint

echo "==> Running unit tests"
npm test

echo "All checks passed"
