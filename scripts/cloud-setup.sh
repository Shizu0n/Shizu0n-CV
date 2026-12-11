#!/usr/bin/env bash
# Bootstrap for Claude Code cloud sessions: install deps and write a keyless .env.
# Idempotent: skips npm ci when node_modules matches the lockfile, never overwrites .env.
set -euo pipefail
cd "$(dirname "$0")/.."

if [ ! -f node_modules/.package-lock.json ] || [ package-lock.json -nt node_modules/.package-lock.json ]; then
  npm ci --no-audit --no-fund
fi

# Secrets are blanked so nothing can reach Gemini, Groq or Supabase with a real key.
if [ ! -f .env ]; then
  sed -E 's/^(GEMINI_API_KEY|GROQ_API_KEY|SUPABASE_URL|SUPABASE_SERVICE_ROLE_KEY)=.*/\1=/' .env.example > .env
fi
