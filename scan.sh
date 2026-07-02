#!/usr/bin/env bash
# Run free security scans locally
echo "=== Trivy filesystem scan ==="
trivy fs --exit-code 1 --severity HIGH,CRITICAL .

echo "=== Checkov IaC scan ==="
checkov --directory . --framework terraform,dockerfile,kubernetes

echo "=== GitLeaks secrets scan ==="
gitleaks detect --source . --verbose
