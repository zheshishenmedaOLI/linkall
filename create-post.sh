#!/usr/bin/env bash
# Create a LinkAll post via the REST API.
# Usage: LINKALL_API_KEY=your_key ./create-post.sh
set -euo pipefail

: "${LINKALL_API_KEY:?Set LINKALL_API_KEY first (never commit it to git)}"

curl -X POST https://post.waitwellapps.com/v1/posts \
  -H "Authorization: Bearer ${LINKALL_API_KEY}" \
  -H "Content-Type: application/json" \
  -d '{
    "content": "Hello from LinkAll!",
    "platforms": ["youtube", "x", "facebook", "instagram", "tiktok"]
  }'
