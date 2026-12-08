# dl-fe — DriveLegal citizen app (React + Vite PWA)

Backend: **dl-be** (FastAPI). This repo is static files only.

| | |
|---|---|
| Dev | `npm install && DRIVELEGAL_API=http://127.0.0.1:8003 npm run dev` |
| Build (auto-deploy entry) | `./build.sh`  → `dist/` |
| Docker | `docker build -t dl-fe . && docker run -p 80:80 -e BACKEND_URL=http://<backend-host>:8003 dl-fe` |
| Plain nginx | serve `dist/`, use `deploy/nginx.conf.template` (replace `${BACKEND_URL}`) |
| CI | `.github/workflows/build.yml` builds on every push and uploads `dist/` |

The browser only ever talks to its own origin (`/api/*`, `/auth/*`); nginx forwards those to the backend, so there is no CORS or API-URL setting to change per environment — only `BACKEND_URL`.
