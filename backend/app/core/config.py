"""Application-level settings.

Centralizes config so no path literals are scattered across modules.
"""

from pathlib import Path

# Repo root is two levels up from this file: backend/app/core/config.py
_BACKEND_DIR = Path(__file__).resolve().parent.parent.parent
REPO_ROOT = _BACKEND_DIR.parent

# Directory where the built SPA lives (populated by `make build`).
STATIC_DIR = REPO_ROOT / "static"
