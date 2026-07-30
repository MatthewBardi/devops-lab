#!/bin/bash

URL="${1:-http://localhost:8080}"

if curl -fsS --max-time 5 "$URL" > /dev/null; then
    echo "Website healthy: $URL"
    exit 0
else
    echo "Website unhealthy: $URL"
    exit 1
fi
