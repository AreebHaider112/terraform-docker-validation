#!/usr/bin/env bash

set -eu

echo "Running automated infrastructure validation..."

if ! response=$(docker exec test-client wget -T 10 -qO- http://web); then
    echo "FAIL: Unable to reach the web container."
    exit 1
fi

echo "PASS: Container-to-container HTTP communication."

if ! printf '%s\n' "$response" | grep -q "IAC_VALIDATION_OK"; then
    echo "FAIL: Expected webpage content not found."
    exit 1
fi

echo "PASS: Custom bind-mounted webpage verified."
echo "SUCCESS: All infrastructure tests passed."
exit 0
