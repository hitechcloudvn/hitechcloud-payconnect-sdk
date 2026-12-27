//! Example: credentials come from `HITECHCLOUD_PAYCONNECT_KEY` / `HITECHCLOUD_PAYCONNECT_SECRET`.
//! Run with `cargo run --example basic`.

use hitechcloud_payconnect::{Client, Options};

#[tokio::main(flavor = "current_thread")]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let client = Client::new(Options::default())?;
    let result = client
        .transactions()
        .list_transactions(Default::default())
        .await?;
    println!("{result}");
    Ok(())
}
