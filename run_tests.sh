#!/usr/bin/env bash
# Master test script for aqei-numerical-validation
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=== aqei-numerical-validation tests ==="

echo "--- Python tests ---"
bash tests/python_tests.sh

echo "--- Mathematica tests ---"
bash tests/mathematica_tests.sh

echo "=== All tests passed ==="
