.PHONY: help setup lint format clean jupyter lab

help:  ## Show this help message
	@echo "📓 EOPF Explorer Notebooks"
	@echo ""
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'

setup:  ## Install dependencies and pre-commit hooks
	@echo "📦 Installing dependencies..."
	uv sync --all-groups
	@echo "🔧 Installing pre-commit hooks..."
	uv run pre-commit install

lint:  ## Check code style with ruff (including notebooks)
	@echo "🔍 Linting with ruff..."
	uv run ruff check .
	uv run nbqa ruff notebooks/

format:  ## Auto-format code with ruff (including notebooks)
	@echo "✨ Formatting with ruff..."
	uv run ruff format .
	uv run nbqa ruff --fix notebooks/

jupyter:  ## Start Jupyter Notebook server
	@echo "📓 Starting Jupyter Notebook..."
	uv run jupyter notebook --notebook-dir=notebooks

lab:  ## Start JupyterLab server
	@echo "🧪 Starting JupyterLab..."
	uv run jupyter lab --notebook-dir=notebooks

clean:  ## Clean generated files and caches
	@echo "🧹 Cleaning generated files..."
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name '*.pyc' -delete 2>/dev/null || true
	find . -type d -name '.ipynb_checkpoints' -exec rm -rf {} + 2>/dev/null || true
	rm -rf .ruff_cache htmlcov .coverage
	@echo "✓ Clean complete"
