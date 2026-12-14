#!/usr/bin/env bash
# Launching Next Startup API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./startup.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/launchingnext/startup" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.launchingnext.com/s/geoutil-com/199876/
