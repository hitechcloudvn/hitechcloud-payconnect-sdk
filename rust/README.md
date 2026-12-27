# hitechcloud-payconnect (Rust)

Official Rust SDK for HiTechCloud Pay Connect. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-payconnect = { git = "https://github.com/hitechcloudvn/hitechcloud-payconnect-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_payconnect::{Client, Options};

# async fn run() -> Result<(), hitechcloud_payconnect::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_PAYCONNECT_URL, HITECHCLOUD_PAYCONNECT_KEY, HITECHCLOUD_PAYCONNECT_SECRET
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
