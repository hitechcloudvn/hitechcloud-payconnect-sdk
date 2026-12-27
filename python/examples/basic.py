"""Example: credentials come from HITECHCLOUD_PAYCONNECT_KEY / HITECHCLOUD_PAYCONNECT_SECRET."""

from hitechcloud_payconnect import ApiError, Payconnect


def main() -> None:
    client = Payconnect()
    try:
        print(client.transactions.list_transactions())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
