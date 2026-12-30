<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud Pay Connect SDK: VietQR payment orders and bank transfer reconciliation in 11 languages"></p>

# HiTechCloud Pay Connect SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for HiTechCloud Pay Connect, reconciliation software that matches incoming transfers with your orders. For shops and software that accept bank transfers into their own account. HiTechCloud does not hold, transfer or collect funds. You need an API key with a signing secret and a connected bank account.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-payconnect-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-payconnect-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="From QR code to matched order: Order with VietQR; Find by your reference; Transactions; Signed webhooks; One API in 11 languages; Requests are signed for you"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Create the order → Show the QR → Money arrives → Webhook"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://payconnect-api.hitechcloud.vn/v1` |
| Authentication | HMAC-SHA256 request signature (`X-PayConnect-Key`, `X-PayConnect-Timestamp`, `X-PayConnect-Nonce`, `X-PayConnect-Signature`) |
| Portal (keys, settings) | <https://payconnect.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/tai-lieu/giai-phap-hitechcloud-pay> |
| Products | [/giai-phap-hitechcloud-pay](https://hitechcloud.vn/giai-phap-hitechcloud-pay) |
| Laravel package | [hitechcloudvn/hitechcloud-payconnect-laravel](https://github.com/hitechcloudvn/hitechcloud-payconnect-laravel) |

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk/releases/download/v0.2.1/hitechcloud-payconnect-0.2.1.tgz` |
| Python 3.10+ | `pip install "hitechcloud-payconnect @ git+https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk@v0.2.1#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-payconnect-sdk/go@v0.2.1` |
| PHP 8.1+ | `composer require hitechcloud/payconnect-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/payconnect-sdk)) |
| Java 17+ | download `hitechcloud-payconnect-0.2.1.jar` from the release (Maven `vn.hitechcloud:hitechcloud-payconnect:0.2.1` once published) |
| C# / .NET 8 | download `HiTechCloud.Payconnect.0.2.1.nupkg` from the release (`dotnet add package HiTechCloud.Payconnect` once published) |
| Ruby 3.1+ | `gem "hitechcloud-payconnect", git: "https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk", tag: "v0.2.1", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-payconnect` ([crates.io](https://crates.io/crates/hitechcloud-payconnect)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-payconnect-kotlin:0.2.1")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk.git", from: "0.2.1")`, product `HiTechCloudPayconnect` |
| Dart 3.3+ / Flutter | `hitechcloud_payconnect: {git: {url: https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk.git, path: dart, ref: v0.2.1}}` (`dart pub add hitechcloud_payconnect` once on pub.dev) |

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

**Kotlin**

```kotlin
val client = Payconnect() // reads HITECHCLOUD_PAYCONNECT_*
val result = client.transactions.listTransactions() // suspend
```

**Swift**

```swift
let client = try Payconnect() // reads HITECHCLOUD_PAYCONNECT_*
let result = try await client.transactions.listTransactions()
```

**Dart / Flutter**

```dart
final client = Payconnect(); // reads HITECHCLOUD_PAYCONNECT_*
final result = await client.transactions.listTransactions();
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_PAYCONNECT_URL` | Base URL (default `https://payconnect-api.hitechcloud.vn/v1`) |
| `HITECHCLOUD_PAYCONNECT_KEY` | API key: key ID `pk_…`; the secret `sk_…` is shown once |
| `HITECHCLOUD_PAYCONNECT_SECRET` | API secret used to sign requests (never sent over the wire) |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

**Request signing.** Each attempt sends a fresh timestamp and a random 32-character hex nonce; the signature is lower-case hex HMAC-SHA256, keyed with your secret, of `METHOD\nTARGET\nTIMESTAMP\nNONCE\nBODY_SHA256`, where TARGET is the request path including `/v1` plus `?query` when present and BODY_SHA256 is the hex SHA-256 of the exact body bytes. The server allows ±5 minutes of clock skew and rejects reused nonces.

> The IP allow-list of a key is optional (empty means any address) and is checked before the signature (`403 source_not_allowed`). Other errors: `401` with `unknown_key`, `stale_timestamp`, `bad_nonce`, `bad_signature` or `replayed_nonce`, and `429 rate_limited`.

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

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
