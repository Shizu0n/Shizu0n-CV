# Shizu0n-CV

## Cloud sessions

`scripts/cloud-setup.sh` runs automatically at session start in Claude Code cloud sessions (SessionStart hook in `.claude/settings.json`, gated on `CLAUDE_CODE_REMOTE=true`). It runs `npm ci` when `node_modules` is missing or older than `package-lock.json`, and writes `.env` from `.env.example` with every API key blanked (only if `.env` is missing).

Set up, build and test:

```bash
bash scripts/cloud-setup.sh
npm run build
npm run type-check
npm test
npm run security:check
npm run knowledge:validate
```

Do not run here: `npm run eval:chat` and `npm run knowledge:ingest` (need real Gemini/Groq/Supabase keys; evals cost Gemini quota). `npm run knowledge:build` fetches live GitHub data and rewrites `data/portfolio-knowledge.json`; run it only when that change is the task. `npm run lint` and `npm run format:check` fail on existing code (not enforced in CI).
