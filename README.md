# Internet Archive & Wayback Machine Scraper Examples

![Python 3.12](https://img.shields.io/badge/Python-3.12-3776AB?style=flat-square&logo=python&logoColor=white)
![Default RAM 256 MB](https://img.shields.io/badge/Default%20RAM-256%20MB-2D333B?style=flat-square)
![Proxy Off by default](https://img.shields.io/badge/Proxy-Off%20by%20default-2EA043?style=flat-square)
![APIs JSON Cursor CDX](https://img.shields.io/badge/APIs-JSON%20%7C%20Cursor%20%7C%20CDX-0969DA?style=flat-square)
![License MIT](https://img.shields.io/badge/License-MIT-2EA043?style=flat-square)

Sample exports, screenshots, and two minimal client scripts for the **Internet Archive & Wayback Machine Scraper** on Apify (`lenivich/internet-archive-scraper`). It extracts books, audio, movies, software, direct download links (`PDF`, `EPUB`, `MP3`, `MP4`), cleaned OCR text, and Wayback Machine CDX snapshots (up to **25,000 items**) via official JSON, cursor Scraping, and CDX APIs in **256 MB RAM** by default (no headless browser, proxy off by default).

**Run it on Apify:** [Internet Archive & Wayback Machine Scraper](https://apify.com/lenivich/internet-archive-scraper)

![Internet Archive & Wayback Machine Scraper dataset overview](assets/2.png)

> 📌 **Repo scope:** only docs, sample files, and client scripts live here. The actor runs on Apify and its source code stays private.

## 📂 Repository contents

| File | Details |
| :--- | :--- |
| [Dataset JSON](samples/dataset_internet-archive-scraper_2026-12-23_09-11-14-637.json) | 25 `texts` records from a default search run (25 top-level fields, ~24.4 KB) |
| [Dataset CSV](samples/dataset_internet-archive-scraper_2026-12-23_09-11-14-637.csv) | Raw Apify CSV export of the same run (25 rows, 41 columns, ~13.7 KB) |
| [Run summary](samples/RUN_SUMMARY.json) | Exported `RUN_SUMMARY` record from Key-Value Store (~1.9 KB) |
| [Input screenshot](assets/1.png) | Actor input form (`1. Start Here` section) |
| [Dataset screenshot](assets/2.png) | `Results Overview` dataset table in Apify Console |
| [Python script](examples/run.py) | Minimal Python client using `apify-client` |
| [cURL script](examples/run.sh) | Minimal Bash script calling the synchronous Apify REST API |

> ⚠️ **CSV flattening tip:** Apify flattens nested arrays in CSV exports, so `collections`, `formats`, and `subjects` expand into `collections/0..`, `formats/0..`, and `subjects/0..`. In this `standard` run (`files: []` across all 25 items), **25 JSON keys turn into 41 CSV columns**; `with_files` and `deep` runs expand `files/0/...` as well. Stick to JSON if you parse data in code.

## 🚀 Quick start

Grab your API token in Apify Console (`Settings -> API & Integrations`) and export it as `APIFY_TOKEN`. Do not hardcode or commit it.

**Apify Console:** open [Internet Archive & Wayback Machine Scraper](https://apify.com/lenivich/internet-archive-scraper), pick a mode (`Search Archive Library`, `Specific Archive Links`, or `Wayback Machine`), `Detail Level`, and `Max Results`, then click Start. Export JSON, CSV, Excel, XML, or HTML from the Output tab, and download `RUN_SUMMARY` from Key-Value Store.

**🐍 Python:**

```bash
pip install apify-client
export APIFY_TOKEN="your_apify_token"
python3 examples/run.py
```

**💻 cURL:**

```bash
export APIFY_TOKEN="your_apify_token"
bash examples/run.sh
```

Both scripts write to `output.json` by default, or to a custom path passed as the first argument. `run.sh` calls `run-sync-get-dataset-items`, which works well for short runs; for bigger crawls (especially `sortBy: "cursor"` or `detailLevel: "deep"`), switch to the async `/runs` endpoint so the request does not time out.

![Internet Archive & Wayback Machine Scraper input UI](assets/1.png)

## ⚙️ Default input

Used by both scripts and the sample dataset:

```json
{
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
}
```

<details>
<summary>⚙️ <b>All 23 input fields & v1 overrides (click to expand)</b></summary>

| Field | Mode | Type / Allowed values | Default | Notes |
| :--- | :--- | :--- | :--- | :--- |
| `mode` | All | `"search"`, `"items"`, `"wayback"` | `"search"` | Auto-switches when pasting `archive.org/details/...` URLs or Wayback domains |
| `query` | Search | string | `""` | Keywords (empty browses or filters by collection/creator) |
| `mediaType` | Search | `"all"`, `"texts"`, `"movies"`, `"audio"`, `"software"`, `"image"`, `"data"`, `"web"` | `"all"` (UI prefill: `"texts"`) | Media type filter |
| `detailLevel` | All | `"standard"`, `"with_files"`, `"deep"` | `"standard"` | `standard`: metadata; `with_files`: direct file links; `deep`: files + reviews + OCR / page text |
| `maxItems` | All | integer (`1`-`25,000`) | `50` (UI prefill: `25`) | Max items or snapshots to save |
| `sortBy` | Search | `"downloads desc"`, `"publicdate desc"`, `"date desc"`, `"date asc"`, `"avg_rating desc"`, `"titleSorter asc"`, `"cursor"` | `"downloads desc"` | `"cursor"` switches to cursor Scraping API (`500+` items) |
| `openLicenseOnly` | Search | boolean | `false` | Creative Commons / Public Domain only |
| `collection` | Search | string | `""` | Example: `"librivoxaudio"` |
| `creator` | Search | string | `""` | Author or creator name |
| `language` | Search | string | `""` | Example: `"eng"`, `"French"`, `"rus"` |
| `yearFrom` | Search / Wayback | integer (`1400`-`2100`) | - | Start year |
| `yearTo` | Search / Wayback | integer (`1400`-`2100`) | - | End year |
| `fileFormats` | Search / Items | array of strings | `[]` | Example: `["PDF", "EPUB"]` |
| `itemUrls` | Items | array of strings or `{"url": "..."}` | `[]` | Full `archive.org/details/...` URLs or plain IDs |
| `waybackUrls` | Wayback | array of strings or `{"url": "..."}` | `[]` | Domains or full URLs (example: `"example.com"`) |
| `waybackMatchType` | Wayback | `"exact"`, `"prefix"`, `"host"`, `"domain"` | `"exact"` | `"domain"` includes subdomains |
| `waybackStatusCode` | Wayback | string | `"200"` | Empty string returns all HTTP status codes |
| `waybackMimeType` | Wayback | string | `""` | Example: `"text/html"`, `"application/pdf"` |
| `waybackCollapse` | Wayback | `""`, `"timestamp:8"`, `"timestamp:6"`, `"timestamp:4"`, `"digest"`, `"urlkey"` | `"timestamp:6"` | All, 1/day, 1/month, 1/year, changed content, or unique URLs |
| `stateStoreName` | All | string | `""` | Monitor name to persist seen items across runs |
| `onlyNew` | All | boolean | `false` | Skip already-seen records (`apify-actor-start` still applies once per run) |
| `speed` | All | `"balanced"`, `"safe"`, `"fast"` | `"balanced"` | `"balanced"` uses 5 parallel requests with AIMD backoff on `429`/`503` |
| `proxyConfiguration` | All | object | `{"useApifyProxy": false}` | Optional Apify Proxy settings |

Backwards-compatible v1 JSON overrides: `includeFiles`, `extractWaybackText`, `concurrency`, `maxFilesPerItem`, `maxTextLength`.

</details>

<details>
<summary>🧩 <b>More input recipes in JSON (click to expand)</b></summary>

Open-license Python texts with PDF/EPUB links and OCR text (RAG corpus):

```json
{
  "mode": "search",
  "query": "\"python programming\"",
  "mediaType": "texts",
  "openLicenseOnly": true,
  "detailLevel": "deep",
  "fileFormats": ["PDF", "EPUB"],
  "maxItems": 25
}
```

Fast metadata crawl of a large collection (cursor API; switch to `"with_files"` for audio links):

```json
{
  "mode": "search",
  "query": "",
  "collection": "librivoxaudio",
  "sortBy": "cursor",
  "detailLevel": "standard",
  "maxItems": 1000
}
```

Unique archived URLs of a domain (SEO 301 redirect map; clear `waybackStatusCode` to `""` for OSINT):

```json
{
  "mode": "wayback",
  "waybackUrls": ["example.com"],
  "waybackMatchType": "domain",
  "waybackStatusCode": "200",
  "waybackMimeType": "text/html",
  "waybackCollapse": "urlkey",
  "detailLevel": "standard",
  "maxItems": 500
}
```

Monitor a page in Wayback Machine with extracted HTML text:

```json
{
  "mode": "wayback",
  "waybackUrls": ["example.com"],
  "waybackMatchType": "exact",
  "yearFrom": 2024,
  "waybackStatusCode": "200",
  "waybackMimeType": "text/html",
  "waybackCollapse": "timestamp:6",
  "detailLevel": "deep",
  "stateStoreName": "example-wayback-watch",
  "onlyNew": true,
  "maxItems": 25
}
```

</details>

## 📊 Sample snapshot

The files in `samples/` come from an unfiltered 25-item `texts` run on December 23, 2026 (`mode: "search"`, `detailLevel: "standard"`, `concurrency: 5`, `proxy: false`, ~3.5 s scrape time). Key totals from [RUN_SUMMARY.json](samples/RUN_SUMMARY.json):

- `119,336,660` total downloads across 25 items, average rating `4.18` (14 rated items)
- `2` open-license items (`Cantorion_sheet_music_collection`, `clashofclans_201803`)
- `totalFileLinks: 0` because `detailLevel` was `"standard"` (`files` is `[]` across all 25 rows)
- Languages as returned by `archive.org`: `"English"` (9), `"eng"` (6), `"Arabic"` (3), `null` (7)

> ⚠️ **What to expect from empty `query` + `downloads desc`:** raw top community downloads include sparse metadata (`publisher` is `null` in 25/25 items, `date` in 23/25, `creator` in 21/25), miscategorized uploads (e.g. a MAME ROM pack under `texts`), and `"Unknown"` or empty `formats`. Pass a `query`, `collection`, or `openLicenseOnly: true` for clean corpora.

## 📦 Output fields & examples

<details>
<summary>📋 <b>Output schema (25 standard / 27 deep archive keys, 14 Wayback keys) (click to expand)</b></summary>

**Archive Item (`recordType: "archive_item"`):**

| Group | Fields |
| :--- | :--- |
| Identity | `recordType`, `identifier`, `title`, `mediaType`, `creator`, `publisher`, `date`, `publicDate`, `language` |
| Licensing | `licenseUrl`, `isOpenLicense` |
| Metrics | `downloads`, `downloadsMonth`, `downloadsWeek`, `rating`, `reviewsCount`, `itemSize` |
| Taxonomy & text | `formats`, `collections`, `subjects`, `description` |
| Links | `url`, `detailsUrl`, `thumbnailUrl` |
| Files (`with_files` / `deep`) | `files` (`name`, `format`, `size`, `downloadUrl`; empty array `[]` in `standard` mode) |
| Deep only (`deep`) | `reviews`, `text` (cleaned OCR text) |

**Wayback Snapshot (`recordType: "wayback_snapshot"`):** `recordType`, `title`, `date`, `url`, `originalUrl`, `waybackUrl`, `timestamp`, `captureDate`, `statusCode`, `mimeType`, `digest`, `length`, `pageTitle`, `text`.

</details>

<details>
<summary>📦 <b>Sample deep archive item JSON (with files[] and OCR) (click to expand)</b></summary>

Shortened `description` and `text` from a `detailLevel: "deep"` run:

```json
{
  "recordType": "archive_item",
  "identifier": "automatetheboringstuffwithpython_new",
  "title": "Automate the boring stuff with Python : practical programming for total beginners",
  "mediaType": "texts",
  "creator": "Sweigart, Albert, author",
  "publisher": "[San Francisco, CA] : No Starch Press",
  "date": "2015",
  "publicDate": "2018-12-31",
  "language": "eng",
  "licenseUrl": "http://creativecommons.org/licenses/by-nc-sa/3.0/us/",
  "isOpenLicense": true,
  "downloads": 182000,
  "downloadsMonth": 2202,
  "downloadsWeek": 336,
  "rating": null,
  "reviewsCount": null,
  "itemSize": 274679451,
  "formats": [
    "Daisy",
    "DjVuTXT",
    "Dublin Core",
    "EPUB",
    "MOBI",
    "OCR Page Index",
    "OCR Search Text",
    "Text PDF",
    "ZIP"
  ],
  "collections": [
    "programming_books",
    "folkscanomy_computer",
    "folkscanomy"
  ],
  "subjects": [
    "Python (Computer program language)",
    "Computer programming",
    "COMPUTERS -- Programming Languages -- General"
  ],
  "description": "1 online resource (1 volume) :; Basic programming skills for total beginners; ...",
  "url": "https://archive.org/details/automatetheboringstuffwithpython_new",
  "detailsUrl": "https://archive.org/details/automatetheboringstuffwithpython_new",
  "thumbnailUrl": "https://archive.org/services/img/automatetheboringstuffwithpython_new",
  "files": [
    {
      "name": "automatetheboringstuffwithpython_new.epub",
      "format": "EPUB",
      "size": 5969563,
      "downloadUrl": "https://archive.org/download/automatetheboringstuffwithpython_new/automatetheboringstuffwithpython_new.epub"
    },
    {
      "name": "automatetheboringstuffwithpython_new.pdf",
      "format": "Text PDF",
      "size": 14880335,
      "downloadUrl": "https://archive.org/download/automatetheboringstuffwithpython_new/automatetheboringstuffwithpython_new.pdf"
    }
  ],
  "reviews": [],
  "text": "AUTOMATE THE BORING STUFF WITH PYTHON PRACTICAL PROGRAMMING FOR TOTAL BEGINNERS AL SWEIGART ..."
}
```

</details>

<details>
<summary>🕰️ <b>Sample Wayback snapshot JSON (wayback mode, deep) (click to expand)</b></summary>

```json
{
  "recordType": "wayback_snapshot",
  "title": "Example Domain",
  "date": "2024-01-01 00:08 UTC",
  "url": "https://web.archive.org/web/20240101000832/https://www.example.com/",
  "originalUrl": "https://www.example.com/",
  "waybackUrl": "https://web.archive.org/web/20240101000832/https://www.example.com/",
  "timestamp": "20240101000832",
  "captureDate": "2024-01-01T00:08:32Z",
  "statusCode": "200",
  "mimeType": "text/html",
  "digest": "JI6OR3QR4CI526JD6TMMNZNV4QPMPQCH",
  "length": 778,
  "pageTitle": "Example Domain",
  "text": "Example Domain Example Domain This domain is for use in illustrative examples in documents. You may use this domain in literature without prior coordination or asking for permission. More information..."
}
```

</details>

## 💡 Good to know & MCP

- **🔓 No proxy or `archive.org` API key needed** on public endpoints; enable Apify Proxy only if rate-limited.
- **🔁 Monitoring & billing:** `onlyNew: true` skips already-seen records when `stateStoreName` is set, though `apify-actor-start` still applies once per run.
- **🚫 Restricted items & DRM:** borrow-only items and DRM-protected files (such as `"LCP Encrypted EPUB"`) cannot be retrieved or decrypted; filter them out via `format` inside `files[]`.
- **📦 Storage:** binary files (`PDF`, `EPUB`, `MP3`, `MP4`) are not saved to Apify storage; you get direct download links and extracted text.
- **🕰️ Wayback duplicates:** `waybackCollapse: "timestamp:6"` keeps 1 capture/month even if content is identical; use `"digest"` for changed content or `"urlkey"` for unique URLs. Raw CDX URL variants (like `http://`, `https://www.`, or `http://user:pass@example.com/`) can appear for the same page.

Plug it into MCP clients via Apify's MCP server:

```json
{
  "mcpServers": {
    "apify": {
      "type": "http",
      "url": "https://mcp.apify.com?tools=lenivich/internet-archive-scraper"
    }
  }
}
```

## 🐛 Bugs & more actors by Lenivich

Script broke or a field went missing? Open an issue in [GitHub Issues](https://github.com/Lenivich/internet-archive-scraper-apify-examples/issues) with your input JSON and error output.

| Actor | Scope |
| :--- | :--- |
| [Bitrix24 Marketplace Scraper](https://apify.com/lenivich/bitrix24-marketplace-scraper) | Apps, install counts, pricing, REST API permission scopes, reviews, and developer contacts across 21 regional Bitrix24 storefronts |
| [WHMCS Marketplace Scraper](https://apify.com/lenivich/whmcs-marketplace-scraper) | WHMCS modules, pricing, compatibility, ratings, and vendor profiles |

---

The [MIT License](LICENSE) covers only the docs, sample exports, and client scripts here. The hosted actor source on Apify stays proprietary. Independent project, not affiliated with or endorsed by the Internet Archive or the Wayback Machine. Users are responsible for complying with `archive.org` Terms of Use and individual item licenses (for example, Creative Commons non-commercial terms).

Copyright (c) 2026 Lenivich •ᴥ•
