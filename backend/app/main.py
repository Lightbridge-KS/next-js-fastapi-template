"""FastAPI application entry point.

Serves two concerns:
  1. JSON API under /api/*
  2. Static SPA files (built by Next.js) at the root /

Order matters: API routes are registered first so /api/* is never
shadowed by the static file catch-all.
"""

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import FileResponse
from fastapi.staticfiles import StaticFiles

from app.api.routes.weather import router as weather_router
from app.core.config import STATIC_DIR

app = FastAPI(
    title="Next.js + FastAPI Template",
    version="0.1.0",
)

# ---------------------------------------------------------------------------
# CORS — Allow the Next.js dev server (port 3000) during development.
# Tighten origins in production.
# ---------------------------------------------------------------------------
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:3000"],
    allow_methods=["*"],
    allow_headers=["*"],
)

# ---------------------------------------------------------------------------
# API routes — mounted under /api
# ---------------------------------------------------------------------------
app.include_router(weather_router, prefix="/api")


# ---------------------------------------------------------------------------
# Health check
# ---------------------------------------------------------------------------
@app.get("/api/health")
async def health():
    return {"status": "ok"}


# ---------------------------------------------------------------------------
# Static SPA — serve the built Next.js output.
# The catch-all route below handles SPA client-side routing by falling back
# to index.html for any path that doesn't match a static file.
# ---------------------------------------------------------------------------
if STATIC_DIR.exists():
    # Serve actual static assets (JS, CSS, images, etc.)
    app.mount("/", StaticFiles(directory=STATIC_DIR, html=True), name="static")
