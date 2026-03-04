# next-js-fastapi-template

Mono-repo template: **Next.js** (static SPA) + **FastAPI** (API + static server).

## Architecture

```
frontend/   →  Next.js (Bun)      →  Builds to static/
backend/    →  FastAPI (uv)       →  Serves API + static/
static/     →  Generated output   →  HTML/CSS/JS from Next.js
Makefile    →  Orchestrates everything
```

## Prerequisites

- [Bun](https://bun.sh/) (TypeScript runtime & package manager)
- [uv](https://docs.astral.sh/uv/) (Python package manager)
- Python ≥ 3.12
- GNU Make

## Quick Start

```bash
# 1. Install dependencies
make install

# 2. Build frontend → static/
make build

# 3. Start FastAPI (serves API + SPA on port 8000)
make dev
```

Open http://localhost:8000 to see the app.

## Development (dual server)

For frontend hot-reload during development:

```bash
# Terminal 1 — FastAPI (API on :8000)
make dev-back

# Terminal 2 — Next.js dev server (HMR on :3000)
make dev-front
```

## Available Make Targets

| Target       | Description                             |
| ------------ | --------------------------------------- |
| `install`    | Install deps for frontend & backend     |
| `dev`        | Run FastAPI dev server (:8000)          |
| `dev-front`  | Run Next.js dev server with HMR (:3000) |
| `build`      | Build frontend → `static/`             |
| `start`      | Build + run FastAPI (production-like)   |
| `lint`       | Lint both projects                      |
| `test`       | Run tests for both projects             |
| `clean`      | Remove build artifacts                  |

## License

MIT
