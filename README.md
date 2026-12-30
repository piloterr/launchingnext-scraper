<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=launchingnext-scraper"><img src="images/banner.png" alt="Launching Next Scraper API by Piloterr – scrape Launching Next data as JSON" width="100%"></a>
</p>

# Launching Next Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=launchingnext-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Launching Next Scraper API** lets you extract public data from Launching Next as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Launching Next Search API** — List startups from a Launching Next topic or listing page: name, tagline, page address, website and image, with the address of the next page.
- **Launching Next Startup API** — Get one Launching Next startup from its URL or slug and id: name, tagline, website, publication date and screenshots, for lead and trend research.

Use it for startup discovery, competitor watch, lead generation, investment sourcing or market research on new products and tools.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Launching Next Search API](#launching-next-search-api) | `/v2/launchingnext/search` | 100 | List startups from a Launching Next topic or listing page |
| [Launching Next Startup API](#launching-next-startup-api) | `/v2/launchingnext/startup` | 100 | Get one Launching Next startup from its URL or slug and id |

## Table of contents

- [How it works](#how-it-works)
- [Launching Next Search API](#launching-next-search-api)
- [Launching Next Startup API](#launching-next-startup-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=launchingnext-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Launching Next Search API

List startups from a Launching Next topic or listing page: name, tagline, page address, website and image, with the address of the next page.

`GET | POST https://api.piloterr.com/v2/launchingnext/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Topic keyword, or the address of a launchingnext.com listing page. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/launchingnext/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "ai",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type LaunchingNextSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    slug?: string;
    image?: string;
    tagline?: string;
    website?: unknown;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "ai",
});

const response = await fetch(`https://api.piloterr.com/v2/launchingnext/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as LaunchingNextSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/launchingnext/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "ai"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "207656",
      "url": "https://www.launchingnext.com/s/vberai/207656/",
      "name": "VberAI",
      "slug": "vberai",
      "image": "https://www.launchingnext.com/images/ss/2026/vberai.jpg",
      "tagline": "AI-Native Game Production Platform for Game Teams",
      "website": null
    },
    {
      "id": "204973",
      "url": "https://www.launchingnext.com/s/taxgrid/204973/",
      "name": "TaxGrid",
      "slug": "taxgrid",
      "image": "https://www.launchingnext.com/images/ss/2026/taxgrid.jpg",
      "tagline": "Get paid for your old tax returns",
      "website": null
    }
  ],
  "pagination": {
    "next": "https://www.launchingnext.com/startups/ai/20/",
    "page": 1,
    "per_page": 20,
    "total_pages": 125,
    "total_results": 2483
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Startups of the page: id, slug, name, tagline, url, website, image. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].slug` | string |  |
| `results[].image` | string |  |
| `results[].tagline` | string |  |
| `results[].website` | null |  |
| `pagination` | object | page, per_page, total_results, total_pages and next page address. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Launching Next Startup API

Get one Launching Next startup from its URL or slug and id: name, tagline, website, publication date and screenshots, for lead and trend research.

`GET | POST https://api.piloterr.com/v2/launchingnext/startup` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full URL of a Launching Next startup page, or its slug and numeric id separated by a slash. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/launchingnext/startup",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.launchingnext.com/s/geoutil-com/199876/",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type LaunchingNextStartup = {
  id?: string;
  url?: string;
  name?: string;
  slug?: string;
  tags?: unknown[];
  image?: string;
  tagline?: string;
  website?: string;
  screenshots?: string[];
  published_on?: string;
};

const params = new URLSearchParams({
  "query": "https://www.launchingnext.com/s/geoutil-com/199876/",
});

const response = await fetch(`https://api.piloterr.com/v2/launchingnext/startup?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as LaunchingNextStartup;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/launchingnext/startup
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.launchingnext.com/s/geoutil-com/199876/"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "199876",
  "url": "https://www.launchingnext.com/s/geoutil-com/199876/",
  "name": "GeoUtil.com",
  "slug": "geoutil-com",
  "tags": [],
  "image": "https://www.launchingnext.com/images/ss/2026/geoutil-com.jpg",
  "tagline": "Free map & geo-file tools that run in your browser",
  "website": "https://geoutil.com/",
  "screenshots": [
    "https://www.launchingnext.com/images/ss/2026/geoutil-com.jpg"
  ],
  "published_on": "2026-12-12"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Numeric identifier taken from the page URL. |
| `url` | string | URL of the Launching Next page. |
| `name` | string | Name of the startup. |
| `slug` | string | Slug taken from the page URL. |
| `tags` | any[] | Tag labels shown on the page; often empty. |
| `image` | string | Main image URL. |
| `tagline` | string | One-line pitch. |
| `website` | string | Website of the startup, from the Visit Website link. |
| `screenshots` | string[] | Screenshot URLs. |
| `published_on` | string | Publication date, YYYY-MM-DD. |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Search | Startup |
|---|---|---|
| cURL (Bash) | [`search`](examples/curl/search.sh) | [`startup`](examples/curl/startup.sh) |
| PHP | [`search`](examples/php/search.php) | [`startup`](examples/php/startup.php) |
| C# | [`search`](examples/csharp/Search.cs) | [`startup`](examples/csharp/Startup.cs) |
| Go | [`search`](examples/go/search.go) | [`startup`](examples/go/startup.go) |
| Java | [`search`](examples/java/SearchExample.java) | [`startup`](examples/java/StartupExample.java) |
| Ruby | [`search`](examples/ruby/search.rb) | [`startup`](examples/ruby/startup.rb) |
| Node.js | [`search`](examples/nodejs/search.mjs) | [`startup`](examples/nodejs/startup.mjs) |

## Practical use cases

- **Startup discovery** — Spot new products and tools as soon as they launch.
- **Competitor watch** — Get alerted when products in your space launch or get featured.
- **Lead generation** — Build lists of new products with their websites and links.
- **Investment sourcing** — Screen early-stage products for deal flow.
- **Market research** — Map categories, pricing and trends among new launches.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Launching Next plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=launchingnext-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Launching Next?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/launchingnext/search` **100**, `/v2/launchingnext/startup` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=launchingnext-scraper) for plans.

### What data does the Launching Next API return?

Each endpoint returns structured JSON: **Launching Next Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].slug`, `results[].image`; **Launching Next Startup** — `id`, `url`, `name`, `slug`, `tags`, `image`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [BetaList Scraper API](https://github.com/piloterr/betalist-scraper)
- [DevHunt Scraper API](https://github.com/piloterr/devhunt-scraper)
- [Fazier Scraper API](https://github.com/piloterr/fazier-scraper)
- [Indie Hackers Scraper API](https://github.com/piloterr/indiehackers-scraper)
- [Microlaunch Scraper API](https://github.com/piloterr/microlaunch-scraper)
- [OpenHunts Scraper API](https://github.com/piloterr/openhunts-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=launchingnext-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=launchingnext-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=launchingnext-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=launchingnext-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Launching Next is a trademark of its respective owner. This repository is not affiliated with or endorsed by Launching Next. Examples are released under the MIT license.</sub>
