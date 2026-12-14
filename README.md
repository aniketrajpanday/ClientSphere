# ClientSphere CRM
Educational CRM starter aligned to Project 06.

## Run with Docker
1. Start Docker Desktop.
2. In PowerShell from this folder run `Copy-Item .env.example .env`.
3. Run `docker compose up --build`.
4. Open http://localhost:3000 (web), http://localhost:4000/health (API), http://localhost:8000/docs (FastAPI).

Stop with Ctrl+C, then `docker compose down`.

## Included
Next.js CRM dashboard, lead creation/list, opportunity pipeline, Express API, FastAPI weighted forecast, PostgreSQL schema/seed data, Docker Compose, basic CI and documentation.

## Important scope note
This is a runnable educational foundation, not a claim that all 15 mandatory assessments are complete. See `docs/ASSESSMENT_TRACKER.md` and `docs/SECURITY_AND_LIMITATIONS.md`. Use synthetic data only.
