# Optional shortcuts. Everything here is a plain uv command; see README.md.

default:
    @just --list

# Use the kernel inside .venv, not a same-named one registered under the home folder.
export JUPYTER_PREFER_ENV_PATH := "1"

# Create or update .venv so it matches pyproject.toml and uv.lock.
setup:
    uv sync

# The gate: everything that must pass before a change is done.
check: lint test

# Style and likely-bug warnings (ruff is a Python linter; it is only written in Rust).
lint:
    uv run ruff check .
    uv run ruff format --check .

# Rewrite files to the standard format.
fmt:
    uv run ruff format .

test:
    uv run pytest -q

# just run script.py
run *args:
    uv run python {{args}}

# Serve JupyterLab in the browser, on this project's .venv.
jupyter:
    uv run jupyter lab

# Run one notebook top to bottom and save its outputs: just run-nb pocs/POC1.ipynb
run-nb path:
    uv run jupyter nbconvert --to notebook --execute --inplace {{path}}

# Make .venv selectable by name in editors that list Jupyter kernels (Zed REPL, VS Code).
register-kernel:
    uv run python -m ipykernel install --user --name cclab

# Remove build output and caches. Source and lock files are untouched.
clean:
    rm -rf .venv .ruff_cache .pytest_cache
    find . -name __pycache__ -type d -prune -exec rm -rf {} +
    find . -name .ipynb_checkpoints -type d -prune -exec rm -rf {} +
