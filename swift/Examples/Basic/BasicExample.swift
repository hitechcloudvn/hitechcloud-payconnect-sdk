// Example: credentials come from HITECHCLOUD_PAYCONNECT_KEY / HITECHCLOUD_PAYCONNECT_SECRET.
// Run: swift run HiTechCloudPayconnectExample
import Foundation
import HiTechCloudPayconnect

@main
struct BasicExample {
    static func main() async {
        do {
            let client = try Payconnect()
            let result = try await client.transactions.listTransactions()
            print(result)
        } catch let error as APIError {
            print("HTTP \(error.status) \(error.code ?? ""): \(error.message)")
        } catch {
            print(error)
        }
    }
}
