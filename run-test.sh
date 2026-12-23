#!/usr/bin/env bash
# Run the JMeter load test in non-GUI mode and build the HTML dashboard.
# Usage: ./run-test.sh [username] [password]
# Without arguments it uses the API_USERNAME and API_PASSWORD environment
# variables, then the demo account.
set -euo pipefail

USERNAME="${1:-${API_USERNAME:-admin}}"
PASSWORD="${2:-${API_PASSWORD:-admin}}"
STAMP="$(date +%Y%m%d-%H%M%S)"
OUT_DIR="results/${STAMP}"

mkdir -p "${OUT_DIR}"
jmeter -n -t BelajarBareng-LoadTest.jmx \
  -Jusername="${USERNAME}" -Jpassword="${PASSWORD}" \
  -l "${OUT_DIR}/results.jtl" -e -o "${OUT_DIR}/report"

echo "Done. Open ${OUT_DIR}/report/index.html"
