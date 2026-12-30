<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Pay Connect SDK"></p>

# HiTechCloud Pay Connect SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

VietQR payment orders and bank transfer reconciliation in 11 languages.

Download: [PowerPoint](hitechcloud-payconnect-sdk-en.pptx) · [PDF](hitechcloud-payconnect-sdk-en.pdf)

## No more matching transfers by eye

| Before | With this project |
| --- | --- |
| Someone compares the bank statement with the order list | A signed order.paid webhook arrives for the matched order |
| Buyers type the amount and reference by hand | The VietQR image carries account, amount and content |
| Each language in the company needs its own client code | One manifest generates 11 clients with the same groups and behaviour |
| Timeouts and rate limits are handled differently in every script | 30 s timeout, up to 3 retries and typed errors in every language |

## From QR code to matched order

<img src="images/features-en.png" alt="Order with VietQR; Find by your reference; Transactions; Signed webhooks; One API in 11 languages; Requests are signed for you">

## One payment

<img src="images/flow-en.png" alt="Create the order → Show the QR → Money arrives → Webhook">

## What the repository contains

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 7 endpoints |
| Endpoint groups: 3 | orders, transactions, banks |
| Webhook helpers | Verify the signature of a delivery on the raw body, in every language |
| hitechcloud-payconnect-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## First call in a few minutes

1. Create an API key at payconnect.hitechcloud.vn
2. Install the package for your language, see the Install table
3. Set the environment variables shown below
4. Run the example in the examples folder of your language

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/payconnect-sdk
cargo add hitechcloud-payconnect

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-payconnect-sdk
pip install "git+https://$REPO@v0.2.1#subdirectory=python"
go get $REPO/go@v0.2.1

export HITECHCLOUD_PAYCONNECT_KEY=...
export HITECHCLOUD_PAYCONNECT_SECRET=...
```

## Before you go live

- **Reconciliation software only.** Refunds and transfers are made in your bank, not through this API
- **Default plan.** 60 requests per minute per key, 1,000 orders per month and 2 receiving accounts
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-payconnect-sdk-en.pdf)
