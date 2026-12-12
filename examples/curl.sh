#!/usr/bin/env bash
# Connecticut New Contractors - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~connecticut-new-contractors"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. New contractor companies in the last 7 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "issuedWithinDays": 7,
    "businessesOnly": true,
    "maxResults": 500
  }'

# 2. Electrical and plumbing contractors (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "contractorTypes": [
      "electrical",
      "plumbing"
    ],
    "issuedWithinDays": 60,
    "maxResults": 200
  }'

# 3. Home improvement contractors near Stamford (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "contractorTypes": [
      "home improvement"
    ],
    "zipCodes": [
      "069"
    ],
    "issuedWithinDays": 90,
    "maxResults": 200
  }'
