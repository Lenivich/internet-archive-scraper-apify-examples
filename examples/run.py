"""Minimal Python client for lenivich/internet-archive-scraper on Apify.

Usage:
    pip install apify-client
    export APIFY_TOKEN="your_apify_token"
    python3 examples/run.py [output_path]
"""

import json
import os
import sys
from apify_client import ApifyClient

ACTOR_ID = "lenivich/internet-archive-scraper"

DEFAULT_INPUT = {
    "maxItems": 25,
    "mediaType": "texts",
    "mode": "search",
    "onlyNew": False,
    "openLicenseOnly": False,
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
        "useApifyProxy": False,
    },
}


def main() -> None:
    token = os.environ.get("APIFY_TOKEN", "").strip()
    if not token:
        sys.exit("Error: APIFY_TOKEN environment variable is not set.")

    output_path = sys.argv[1] if len(sys.argv) > 1 else "output.json"

    client = ApifyClient(token)
    run = client.actor(ACTOR_ID).call(run_input=DEFAULT_INPUT)

    if not run or run.get("status") != "SUCCEEDED":
        status = run.get("status", "UNKNOWN") if run else "NO_RUN"
        run_id = run.get("id", "unknown") if run else "unknown"
        sys.exit(f"Error: Actor run did not succeed (status={status}, runId={run_id}).")

    dataset_id = run.get("defaultDatasetId")
    if not dataset_id:
        sys.exit("Error: Actor run returned no defaultDatasetId.")

    items = list(client.dataset(dataset_id).iterate_items())

    with open(output_path, "w", encoding="utf-8") as f:
        json.dump(items, f, ensure_ascii=False, indent=2)

    print(f"Saved {len(items)} items to {output_path}")


if __name__ == "__main__":
    main()
