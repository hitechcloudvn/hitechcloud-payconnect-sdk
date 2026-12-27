// Example (not a test): credentials come from HITECHCLOUD_PAYCONNECT_KEY / HITECHCLOUD_PAYCONNECT_SECRET.
using System;
using System.Threading.Tasks;
using HiTechCloud.Payconnect;

namespace HiTechCloud.Payconnect.Tests
{
    internal static class Example
    {
        public static async Task RunAsync()
        {
            var client = new PayconnectClient();
            try
            {
                Console.WriteLine(await client.Transactions.ListTransactionsAsync());
            }
            catch (ApiException e)
            {
                Console.Error.WriteLine($"HTTP {e.Status} {e.Code}: {e.Message}");
            }
        }
    }
}
