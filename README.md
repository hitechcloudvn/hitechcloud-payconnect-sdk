> **English** | [Tiếng Việt](README.vi.md)

# HiTechCloud Pay Connect SDK

[![CI](https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Create VietQR payment orders and reconcile bank transfers into your own bank account. Reconciliation software only: money goes straight to your company's account; HiTechCloud does not hold, transfer or collect funds.

Official SDKs for **HiTechCloud Pay Connect** in 8 languages: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust. 7 endpoints in 3 groups, all generated from one manifest so every language behaves the same.

| | |
|---|---|
| API base URL | `https://payconnect-api.hitechcloud.vn/v1` |
| Authentication | HMAC-SHA256 request signature (`X-PayConnect-Key`, `X-PayConnect-Timestamp`, `X-PayConnect-Nonce`, `X-PayConnect-Signature`) |
| Portal (keys, settings) | <https://payconnect.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/tai-lieu/giai-phap-hitechcloud-pay> |
| Products | [/giai-phap-hitechcloud-pay](https://hitechcloud.vn/giai-phap-hitechcloud-pay) |
| Laravel package | [hitechcloudvn/hitechcloud-payconnect-laravel](https://github.com/hitechcloudvn/hitechcloud-payconnect-laravel) |

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_PAYCONNECT_URL` | Base URL (default `https://payconnect-api.hitechcloud.vn/v1`) |
| `HITECHCLOUD_PAYCONNECT_KEY` | API key (pk_<base64url> (key id) + sk_<base64url> secret (shown once)) |
| `HITECHCLOUD_PAYCONNECT_SECRET` | API secret used to sign requests (never sent over the wire) |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

**Request signing.** Each attempt sends a fresh timestamp and a random 32-character hex nonce; the signature is lower-case hex HMAC-SHA256, keyed with your secret, of `METHOD\nTARGET\nTIMESTAMP\nNONCE\nBODY_SHA256`, where TARGET is the request path including `/v1` plus `?query` when present and BODY_SHA256 is the hex SHA-256 of the exact body bytes. The server allows ±5 minutes of clock skew and rejects reused nonces.

> Optional IP allow-list per key (empty = any IP); checked BEFORE the signature → 403 source_not_allowed. Errors: 401 unknown_key | stale_timestamp | bad_nonce | bad_signature | replayed_nonce; 429 rate_limited.

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk/releases); registry publishing (npm, PyPI, Packagist, Maven Central, NuGet, RubyGems, crates.io) is prepared and switched on once the registry tokens are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk/releases/download/v0.1.0/hitechcloud-payconnect-0.1.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-payconnect @ git+https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk@v0.1.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-payconnect-sdk/go@v0.1.0` |
| PHP 8.1+ | add `{"type": "vcs", "url": "https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk"}` to `repositories`, then `composer require hitechcloud/payconnect-sdk:^0.1` |
| Java 17+ | download `hitechcloud-payconnect-0.1.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-payconnect:0.1.0` once published) |
| C# / .NET 8 | download `HiTechCloud.Payconnect.0.1.0.nupkg` from the release (`dotnet add package HiTechCloud.Payconnect` once published) |
| Ruby 3.1+ | `gem "hitechcloud-payconnect", git: "https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk", tag: "v0.1.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `hitechcloud-payconnect = { git = "https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk", tag = "v0.1.0" }` |

## Quick start

**TypeScript**

```ts
import { Payconnect } from "hitechcloud-payconnect";

const client = new Payconnect({ apiKey: process.env.HITECHCLOUD_PAYCONNECT_KEY, apiSecret: process.env.HITECHCLOUD_PAYCONNECT_SECRET });
const result = await client.transactions.listTransactions();
```

**Python**

```python
from hitechcloud_payconnect import Payconnect

client = Payconnect()  # reads HITECHCLOUD_PAYCONNECT_* from the environment
result = client.transactions.list_transactions()
```

**Go**

```go
client, err := payconnect.NewClient(payconnect.Options{}) // reads HITECHCLOUD_PAYCONNECT_*
result, err := client.Transactions.ListTransactions(ctx, nil)
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/)) has its own README, an example and tests.

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `orders` | POST | `/orders` | Create a pending order with its VietQR (includes qr_png_base64). |
| `orders` | GET | `/orders` | Find an order by your order_ref. |
| `orders` | GET | `/orders/{id}` | Order details (status pending\|paid\|partial\|overpaid\|expired\|cancelled, transfer info, qr_payload). |
| `orders` | GET | `/orders/{id}/qr` | Order details plus the VietQR image as qr_png_base64. |
| `orders` | POST | `/orders/{id}/cancel` | Cancel a pending or expired order. |
| `transactions` | GET | `/transactions` | Reconciled bank transactions, 100 per call: newest first, or ascending after after_id. |
| `banks` | GET | `/banks` | Supported banks [{bin, name}]. |

Call any other path with the generic `request` method of each client.

## Webhooks

HiTechCloud Pay Connect signs every delivery in `X-PayConnect-Signature` (timestamp in `X-PayConnect-Timestamp`). Verify the **raw** request body before parsing it; every SDK exposes `verifyWebhook` / `verify_webhook` / `VerifyWebhook` and a boolean helper (constant-time comparison, timestamp tolerance 300 s).

Events: `order.paid`, `order.partial`, `order.overpaid`, `transaction.review`, `ping`.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"ok":false,"error":"<code>"}`.
## Limits

Default plan: 60 API requests/min per key (ceiling 1200), 1,000 orders/month, 2 keys, 2 webhooks, 2 receiving accounts. Edge: 10 req/s per IP (burst 20). Request body ≤ 64,000 bytes.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)
