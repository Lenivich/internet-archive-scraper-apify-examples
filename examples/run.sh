#!/usr/bin/env bash
set -euo pipefail

# Minimal Bash/cURL client for lenivich/internet-archive-scraper on Apify.
# Usage:
#   export APIFY_TOKEN="your_apify_token"
#   bash examples/run.sh [output_path]

if [ -z "${APIFY_TOKEN:-}" ]; then
  echo "Error: APIFY_TOKEN environment variable is not set." >&2
  exit 1
fi

OUTPUT_PATH="${1:-output.json}"
API_URL="https://api.apify.com/v2/acts/lenivich~internet-archive-scraper/run-sync-get-dataset-items"

TMP_FILE="$(mktemp)"
trap 'rm -f "$TMP_FILE"' EXIT

PAYLOAD='{
  "maxItems": 25,
  "mediaType": "texts",
  "mode": "search",
  "onlyNew": false,
  "openLicenseOnly": false,
  "waybackCollapse": "timestamp:6",
  "query": "",
  "detailLevel": "standard",
  "sortBy": "downloads desc",
  "collection": "",
  "creator": "",
  "language": "",
  "fileFormats": [],
  "itemUrls": [],
  "waybackUrls": [],
  "waybackMatchType": "exact",
  "waybackStatusCode": "200",
  "waybackMimeType": "",
  "stateStoreName": "",
  "speed": "balanced",
  "proxyConfiguration": {
    "useApifyProxy": false
  }
}'

HTTP_CODE="$(curl -sS -X POST "$API_URL" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" \
  -H "Content-Type: application/json" \
  -d "$PAYLOAD" \
  -o "$TMP_FILE" \
  -w "%{http_code}")"

case "$HTTP_CODE" in
  2??)
    mv "$TMP_FILE" "$OUTPUT_PATH"
    echo "Saved dataset items to ${OUTPUT_PATH} (HTTP ${HTTP_CODE})"
    ;;
  *)
    echo "Error: Apify API returned HTTP ${HTTP_CODE}." >&2
    if [ -s "$TMP_FILE" ]; then
      cat "$TMP_FILE" >&2
      echo "" >&2
    fi
    exit 1
    ;;
esac
