#!/usr/bin/env bash
set -euo pipefail

# Default data path if not provided by Render env var
export MAZI_DATA_PATH="${MAZI_DATA_PATH:-data/habitat_index_H.nc}"

echo "Starting MaziShark backend with MAZI_DATA_PATH=$MAZI_DATA_PATH on port ${PORT:-8000}"

uvicorn backend.main:app --host 0.0.0.0 --port "${PORT:-8000}"

