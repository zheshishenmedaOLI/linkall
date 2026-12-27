# LinkAll
[![LinkAll | Product Hunt](https://api.producthunt.com/widgets/embed-image/v1/featured.svg?post_id=1383937&theme=light)](https://www.producthunt.com/products/linkall?utm_source=badge-featured&utm_medium=badge&utm_souce=badge-featured)

**We're live on Product Hunt!** If LinkAll helps you, please [upvote LinkAll on Product Hunt](https://www.producthunt.com/products/linkall).
**Publish once. Post to all your platforms.**

LinkAll is a hosted unified posting API and MCP server for AI agents and creators. Connect **your own** YouTube, TikTok, X, Facebook, and Instagram accounts, then publish from one API call, one MCP tool call, or the web console.

> LinkAll is the developer/operator of the service only. Content is published only to accounts that each customer connects themselves. We never post from the developer's accounts on a customer's behalf.

- Website / console: https://post.waitwellapps.com
- Terms: https://post.waitwellapps.com/terms
- Privacy: https://post.waitwellapps.com/privacy
- Product Hunt: https://www.producthunt.com/products/linkall
- Support: support@waitwellapps.com

## How it works

1. **Subscribe** to a LinkAll plan.
2. **Connect your own platform accounts** (YouTube / TikTok / X / Facebook / Instagram) via OAuth.
3. **Publish once** via the web console, REST API, or MCP — LinkAll posts to your connected accounts and reports clicks and shares.

## Pricing

| Plan | Price | Included posting balance |
| --- | ---: | ---: |
| Free | $0 | $1.00 |
| Starter | $19.99/mo | $20.00 |
| Standard | $39.99/mo | $60.00 |
| Pro | $79.99/mo | $150.00 |

Usage pricing (charged from balance, **failed posts are not charged**):

- Normal platform post: **$0.02 / platform**
- X post without a link: **$0.10**
- X post with a link: **$1.00**
- Video processing: **$0.10 / minute** + **$0.02 / platform** to publish

Taxes may be added at checkout where applicable.

## MCP

LinkAll exposes a remote MCP endpoint:

```
https://post.waitwellapps.com/mcp
```

Authenticate with your LinkAll API key (shown once after registration — store it safely, never commit it to git):

```
Authorization: Bearer YOUR_LINKALL_API_KEY
```

Example client configuration: see [`examples/mcp.json`](examples/mcp.json).

Available tools include:

- `post_create` — publish content to connected platforms
- `post_list` — list your posts
- `account_list` — list your connected accounts
- `analytics_get` — clicks and shares for your posts

## REST API

Create a post:

```bash
curl -X POST https://post.waitwellapps.com/v1/posts \
  -H "Authorization: Bearer YOUR_LINKALL_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "content": "Hello from LinkAll!",
    "platforms": ["youtube", "x", "facebook", "instagram", "tiktok"]
  }'
```

See [`examples/create-post.sh`](examples/create-post.sh).

Health / pricing check (no auth):

```bash
curl https://post.waitwellapps.com/health
```

## What's in this repository

This repository contains the open-source **client materials**: documentation, MCP configuration examples, and API usage examples.

The hosted LinkAll service (server, billing, OAuth credentials, and platform integrations) is proprietary and operated at https://post.waitwellapps.com. No secrets, API keys, or platform credentials are included in this repository.

## Security

- Never commit your LinkAll API key or platform tokens. Use environment variables or your MCP client's secret store.
- If a key leaks, reset it from the LinkAll console immediately.
- Report security issues to support@waitwellapps.com.

## License

The contents of this repository (docs and examples) are released under the MIT License — see [`LICENSE`](LICENSE). This license does not apply to the hosted LinkAll service.
