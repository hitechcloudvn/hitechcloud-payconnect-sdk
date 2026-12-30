<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud Pay Connect: Tạo đơn VietQR và đối soát chuyển khoản bằng 11 ngôn ngữ"></p>

# SDK HiTechCloud Pay Connect

[English](README.md) · **Tiếng Việt**

Bộ thư viện gọi HiTechCloud Pay Connect, phần mềm đối soát khớp tiền chuyển khoản với đơn hàng của bạn. Dành cho cửa hàng và phần mềm nhận chuyển khoản vào tài khoản của chính mình. HiTechCloud không giữ, không chuyển, không thu hộ tiền. Bạn cần khoá API kèm secret ký và tài khoản ngân hàng đã kết nối.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-payconnect-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-payconnect-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Từ mã QR đến đơn đã khớp: Đơn kèm VietQR; Tìm theo mã của bạn; Giao dịch; Webhook có ký; Một API, 11 ngôn ngữ; Tự ký yêu cầu"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Tạo đơn → Hiện mã QR → Tiền về → Webhook"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://payconnect-api.hitechcloud.vn/v1` |
| Xác thực | Chữ ký HMAC-SHA256 trên từng yêu cầu (`X-PayConnect-Key`, `X-PayConnect-Timestamp`, `X-PayConnect-Nonce`, `X-PayConnect-Signature`) |
| Cổng quản lý (tạo khoá, cấu hình) | <https://payconnect.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/tai-lieu/giai-phap-hitechcloud-pay> |
| Sản phẩm | [/giai-phap-hitechcloud-pay](https://hitechcloud.vn/giai-phap-hitechcloud-pay) |
| Package Laravel | [hitechcloudvn/hitechcloud-payconnect-laravel](https://github.com/hitechcloudvn/hitechcloud-payconnect-laravel) |

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk/releases/download/v0.2.1/hitechcloud-payconnect-0.2.1.tgz` |
| Python 3.10+ | `pip install "hitechcloud-payconnect @ git+https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk@v0.2.1#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-payconnect-sdk/go@v0.2.1` |
| PHP 8.1+ | `composer require hitechcloud/payconnect-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/payconnect-sdk)) |
| Java 17+ | tải `hitechcloud-payconnect-0.2.1.jar` trong release (Maven `vn.hitechcloud:hitechcloud-payconnect:0.2.1` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Payconnect.0.2.1.nupkg` trong release (`dotnet add package HiTechCloud.Payconnect` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-payconnect", git: "https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk", tag: "v0.2.1", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-payconnect` ([crates.io](https://crates.io/crates/hitechcloud-payconnect)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-payconnect-kotlin:0.2.1")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk.git", from: "0.2.1")`, product `HiTechCloudPayconnect` |
| Dart 3.3+ / Flutter | `hitechcloud_payconnect: {git: {url: https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk.git, path: dart, ref: v0.2.1}}` (`dart pub add hitechcloud_payconnect` khi đã lên pub.dev) |

## Bắt đầu nhanh

**TypeScript**

```ts
import { Payconnect } from "hitechcloud-payconnect";

const client = new Payconnect({ apiKey: process.env.HITECHCLOUD_PAYCONNECT_KEY, apiSecret: process.env.HITECHCLOUD_PAYCONNECT_SECRET });
const result = await client.transactions.listTransactions();
```

**Python**

```python
from hitechcloud_payconnect import Payconnect

client = Payconnect()  # đọc HITECHCLOUD_PAYCONNECT_* từ biến môi trường
result = client.transactions.list_transactions()
```

**Go**

```go
client, err := payconnect.NewClient(payconnect.Options{}) // đọc HITECHCLOUD_PAYCONNECT_*
result, err := client.Transactions.ListTransactions(ctx, nil)
```

**Kotlin**

```kotlin
val client = Payconnect() // đọc HITECHCLOUD_PAYCONNECT_*
val result = client.transactions.listTransactions() // suspend
```

**Swift**

```swift
let client = try Payconnect() // đọc HITECHCLOUD_PAYCONNECT_*
let result = try await client.transactions.listTransactions()
```

**Dart / Flutter**

```dart
final client = Payconnect(); // đọc HITECHCLOUD_PAYCONNECT_*
final result = await client.transactions.listTransactions();
```

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_PAYCONNECT_URL` | URL gốc (mặc định `https://payconnect-api.hitechcloud.vn/v1`) |
| `HITECHCLOUD_PAYCONNECT_KEY` | Khoá API: mã khoá `pk_…`; secret `sk_…` chỉ hiện một lần |
| `HITECHCLOUD_PAYCONNECT_SECRET` | Secret dùng để ký yêu cầu (không bao giờ gửi đi) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

**Ký yêu cầu.** Mỗi lần gửi (kể cả thử lại) dùng timestamp mới và nonce ngẫu nhiên 32 ký tự hex; chữ ký là HMAC-SHA256 dạng hex chữ thường, khoá bằng secret, trên chuỗi `METHOD\nTARGET\nTIMESTAMP\nNONCE\nBODY_SHA256`; TARGET là đường dẫn gồm cả `/v1` cộng `?query` nếu có, BODY_SHA256 là SHA-256 hex của đúng các byte thân yêu cầu. Máy chủ cho lệch giờ ±5 phút và từ chối nonce dùng lại.

> Danh sách IP của khoá là tuỳ chọn (để trống nghĩa là mọi IP) và được kiểm tra trước chữ ký (`403 source_not_allowed`). Lỗi khác: `401` với `unknown_key`, `stale_timestamp`, `bad_nonce`, `bad_signature` hoặc `replayed_nonce`, và `429 rate_limited`.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `orders` | POST | `/orders` | Tạo đơn chờ thanh toán kèm VietQR (có qr_png_base64). |
| `orders` | GET | `/orders` | Tìm đơn theo order_ref của bạn. |
| `orders` | GET | `/orders/{id}` | Chi tiết đơn (trạng thái pending\|paid\|partial\|overpaid\|expired\|cancelled, thông tin chuyển khoản, qr_payload). |
| `orders` | GET | `/orders/{id}/qr` | Chi tiết đơn kèm ảnh VietQR qr_png_base64. |
| `orders` | POST | `/orders/{id}/cancel` | Huỷ đơn đang chờ hoặc đã hết hạn. |
| `transactions` | GET | `/transactions` | Giao dịch đã đối soát, 100 dòng mỗi lần: mới nhất trước, hoặc tăng dần sau after_id. |
| `banks` | GET | `/banks` | Danh sách ngân hàng [{bin, name}]. |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Webhook

HiTechCloud Pay Connect ký mỗi lần gửi trong header `X-PayConnect-Signature` (timestamp ở `X-PayConnect-Timestamp`). Hãy xác minh trên **thân thô** trước khi parse; mọi SDK có hàm `verifyWebhook` / `verify_webhook` / `VerifyWebhook` và hàm trả boolean (so sánh thời gian hằng, dung sai timestamp 300 giây).

Sự kiện: `order.paid`, `order.partial`, `order.overpaid`, `transaction.review`, `ping`.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `{"ok":false,"error":"<code>"}`.

## Giới hạn

Gói mặc định: 60 yêu cầu/phút mỗi khoá (trần 1200), 1.000 đơn/tháng, 2 khoá, 2 webhook, 2 tài khoản nhận. Biên: 10 yêu cầu/giây/IP (burst 20). Thân ≤ 64.000 byte.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
