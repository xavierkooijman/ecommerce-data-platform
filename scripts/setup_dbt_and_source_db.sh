#!/usr/bin/env bash
set -e

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_ROOT"

# Load and export environment variables
set -a
source .env
set +a

# Generate source data
uv run python scripts/seed_source.py

# Install dbt dependencies
uv run dbt deps --project-dir dbt

# Build date dimension
uv run dbt build --project-dir dbt --select dim_date --indirect-selection cautious