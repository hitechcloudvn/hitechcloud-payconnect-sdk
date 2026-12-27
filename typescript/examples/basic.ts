// Example: credentials come from HITECHCLOUD_PAYCONNECT_KEY / HITECHCLOUD_PAYCONNECT_SECRET.
import { Payconnect, ApiError } from "../src";

export async function main(): Promise<void> {
  const client = new Payconnect();
  const result = await client.transactions.listTransactions();
  console.log(JSON.stringify(result, null, 2));
}

if (require.main === module) {
  main().catch((error: unknown) => {
    if (error instanceof ApiError) console.error(`HTTP ${error.status} ${error.code ?? ""}: ${error.message}`);
    else console.error(error);
    process.exitCode = 1;
  });
}
