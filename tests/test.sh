#!/bin/bash

# Ensure the log directory exists
mkdir -p /logs/verifier/

# Run pytest and generate the required CTRF report
# Note: pytest and pytest-json-ctrf are installed via the Dockerfile
pytest tests/test_outputs.py --json-report --json-report-file=/logs/verifier/ctrf.json

# Capture the exit code and write the reward to the required location
if [ $? -eq 0 ]; then
  echo 1 > /logs/verifier/reward.txt
else
  echo 0 > /logs/verifier/reward.txt
fi

import json
with open('/app/report.json', 'w') as f:
    json.dump(data, f)