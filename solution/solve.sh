#!/bin/bash
set -euo pipefail

# Ensure the output directory exists
mkdir -p /app

# Run the solving script and pipe output to report.json
# We assume solve.py prints the results to stdout or manages the file
python3 /solution/solve.py > /app/report.json

# If solve.py already creates /app/report.json, the line above is enough.
# If it doesn't, ensure your python script is saving to /app/report.json