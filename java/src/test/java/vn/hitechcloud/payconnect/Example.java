// Example (not a test): credentials come from HITECHCLOUD_PAYCONNECT_KEY / HITECHCLOUD_PAYCONNECT_SECRET.
package vn.hitechcloud.payconnect;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        PayconnectClient client = PayconnectClient.fromEnvironment();
        try {
            System.out.println(client.transactions().listTransactions());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}
