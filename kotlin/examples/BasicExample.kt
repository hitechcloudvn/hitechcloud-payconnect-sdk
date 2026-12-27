// Example: credentials come from HITECHCLOUD_PAYCONNECT_KEY / HITECHCLOUD_PAYCONNECT_SECRET.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-payconnect-kotlin:0.2.0.
package vn.hitechcloud.kotlin.payconnect.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.payconnect.ApiException
import vn.hitechcloud.kotlin.payconnect.Payconnect

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = Payconnect()
        try {
            val result = client.transactions.listTransactions()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
