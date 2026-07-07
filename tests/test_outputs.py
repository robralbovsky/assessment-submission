import json
import pytest
from pathlib import Path

# Note: These expected values should match the output of your oracle/solution
EXPECTED_DATA = {
    "total_requests": 10,
    "unique_ips": 3,
    "top_path": "/index.html"
}

def test_report_exists():
    """1. The agent must produce an absolute path /app/report.json."""
    assert Path("/app/report.json").exists(), "no report.json found"

def test_report_format():
    """2. The report must be a valid JSON file."""
    try:
        with open("/app/report.json", "r") as f:
            json.load(f)
    except json.JSONDecodeError:
        pytest.fail("report.json is not valid JSON")

def test_report_content():
    """3. The report must contain accurate summary statistics."""
    with open("/app/report.json", "r") as f:
        data = json.load(f)
    
    assert data == EXPECTED_DATA, f"Report content mismatch. Expected {EXPECTED_DATA}, got {data}"