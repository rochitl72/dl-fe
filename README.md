# dl-fe — DriveLegal citizen app (React + Vite PWA)

Backend: **dl-be** (FastAPI). This repo is static files only.

| | |
|---|---|
| Dev | `npm install && DRIVELEGAL_API=http://127.0.0.1:8003 npm run dev` |
| Build (auto-deploy entry) | `./build.sh`  → `dist/` |
| CI | `.github/workflows/build.yml` builds on every push and uploads `dist/` |

The browser only ever talks to its own origin (`/api/*`, `/auth/*`); nginx forwards those to the backend, so there is no CORS or API-URL setting to change per environment — only `BACKEND_URL`.

## Serving
Serve `dist/` as a single-page app (unknown paths -> `index.html`) and forward `/api/*` (and `/auth/*` for dl-fe) to the backend on port 8003. The browser only talks to its own origin, so no API-URL setting is needed.
