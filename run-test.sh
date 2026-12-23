#!/usr/bin/env bash
# Run the JMeter load test in non-GUI mode and build the HTML dashboard.
# Usage: ./run-test.sh [username] [password]
# Defaults to the public demo account of the Belajar Bareng API.
set -euo pipefail

USERNAME="${1:-admin}"
PASSWORD="${2:-admin}"
STAMP="$(date +%Y%m%d-%H%M%S)"
OUT_DIR="results/${STAMP}"

mkdir -p "${OUT_DIR}"
jmeter -n -t BelajarBareng-LoadTest.jmx \
  -Jusername="${USERNAME}" -Jpassword="${PASSWORD}" \
  -l "${OUT_DIR}/results.jtl" -e -o "${OUT_DIR}/report"

echo "Done. Open ${OUT_DIR}/report/index.html"
