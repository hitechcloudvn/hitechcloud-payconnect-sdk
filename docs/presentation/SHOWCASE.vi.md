<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud Pay Connect"></p>

# Showcase: SDK HiTechCloud Pay Connect

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Tạo đơn VietQR và đối soát chuyển khoản bằng 11 ngôn ngữ.

Tải về: [PowerPoint](hitechcloud-payconnect-sdk-vi.pptx) · [PDF](hitechcloud-payconnect-sdk-vi.pdf)

## Không còn dò sao kê bằng mắt

| Trước đây | Với dự án này |
| --- | --- |
| Có người phải so sao kê với danh sách đơn hàng | Webhook order.paid có chữ ký báo đúng đơn đã khớp |
| Người mua tự gõ số tiền và nội dung | Ảnh VietQR mang sẵn tài khoản, số tiền và nội dung |
| Mỗi ngôn ngữ trong công ty lại phải viết một client riêng | Một manifest sinh ra 11 client cùng nhóm hàm, cùng cách hoạt động |
| Mỗi script xử lý hết giờ và giới hạn tần suất một kiểu | Hết giờ sau 30 giây, thử lại tối đa 3 lần, lỗi có kiểu ở mọi ngôn ngữ |

## Từ mã QR đến đơn đã khớp

<img src="images/features-vi.png" alt="Đơn kèm VietQR; Tìm theo mã của bạn; Giao dịch; Webhook có ký; Một API, 11 ngôn ngữ; Tự ký yêu cầu">

## Một lượt thanh toán

<img src="images/flow-vi.png" alt="Tạo đơn → Hiện mã QR → Tiền về → Webhook">

## Kho mã gồm những gì

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 7 endpoint |
| Nhóm endpoint: 3 | orders, transactions, banks |
| Hàm kiểm chữ ký webhook | Kiểm chữ ký webhook trên thân thô, có ở mọi ngôn ngữ |
| hitechcloud-payconnect-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Gọi API lần đầu trong vài phút

1. Tạo khoá API tại payconnect.hitechcloud.vn
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt các biến môi trường như bên dưới
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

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

## Trước khi chạy thật

- **Chỉ là phần mềm đối soát.** Hoàn tiền và chuyển tiền thực hiện ở ngân hàng, không qua API này
- **Gói mặc định.** 60 yêu cầu mỗi phút mỗi khoá, 1.000 đơn mỗi tháng và 2 tài khoản nhận
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-payconnect-sdk-vi.pdf)
