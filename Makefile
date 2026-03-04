# ============================================================================
# next-js-fastapi-template — Mono-repo Makefile
# ============================================================================
# Tools: Bun (frontend), uv (backend)
#
# Targets:
#   make install      Install deps for both frontend & backend
#   make dev          Run backend dev server (serves API + static)
#   make dev-front    Run Next.js dev server (HMR, port 3000)
#   make build        Build frontend → static/, ready for FastAPI
#   make start        Production-like: build + run backend
#   make clean        Remove build artifacts
#   make lint         Lint both projects
#   make test         Test both projects
#   make help         Show this help
# ============================================================================

.PHONY: install install-front install-back \
        dev dev-front dev-back \
        build build-front \
        start clean lint test help

# --- Directories ---
FRONTEND_DIR := frontend
BACKEND_DIR  := backend
STATIC_DIR   := static

# ============================================================================
# Install
# ============================================================================

install: install-front install-back ## Install all dependencies

install-front: ## Install frontend dependencies
	cd $(FRONTEND_DIR) && bun install

install-back: ## Install backend dependencies
	cd $(BACKEND_DIR) && uv sync

# ============================================================================
# Development
# ============================================================================

dev: dev-back ## Run FastAPI dev server (serves API + static at :8000)

dev-back: ## Run FastAPI dev server
	cd $(BACKEND_DIR) && uv run fastapi dev app/main.py --port 8000

dev-front: ## Run Next.js dev server with HMR (port 3000)
	cd $(FRONTEND_DIR) && bun run dev

# ============================================================================
# Build
# ============================================================================

build: build-front ## Build frontend and copy to static/

build-front: ## Export Next.js as static SPA → static/
	cd $(FRONTEND_DIR) && bun run build
	@echo "--- Copying frontend build output to $(STATIC_DIR)/ ---"
	rm -rf $(STATIC_DIR)/*
	rsync -a --exclude='*.txt' $(FRONTEND_DIR)/out/ $(STATIC_DIR)/
	@echo "--- Static build ready in $(STATIC_DIR)/ ---"

# ============================================================================
# Production-like
# ============================================================================

start: build ## Build frontend, then run FastAPI (production-like)
	cd $(BACKEND_DIR) && uv run fastapi run app/main.py --port 8000

# ============================================================================
# Quality
# ============================================================================

lint: ## Lint frontend & backend
	cd $(FRONTEND_DIR) && bun run lint
	cd $(BACKEND_DIR) && uv run ruff check app/

test: ## Run tests for frontend & backend
	cd $(FRONTEND_DIR) && bun run test
	cd $(BACKEND_DIR) && uv run pytest

# ============================================================================
# Cleanup
# ============================================================================

clean: ## Remove build artifacts
	rm -rf $(FRONTEND_DIR)/.next
	rm -rf $(FRONTEND_DIR)/out
	rm -rf $(STATIC_DIR)/*
	touch $(STATIC_DIR)/.gitkeep
	find $(BACKEND_DIR) -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	@echo "--- Cleaned ---"

# ============================================================================
# Help
# ============================================================================

help: ## Show available targets
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'