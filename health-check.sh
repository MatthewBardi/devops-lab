#!/bin/bash

URL="${1:-http://localhost:8080}"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
if curl -fsS --max-time 5 "$URL" > /dev/null; then
    echo "[$TIMESTAMP] Website healthy: $URL"
    exit 0
else
    echo "[$TIMESTAMP] Website unhealthy: $URL"
    exit 1
fi
