// Example: credentials come from HITECHCLOUD_PAYCONNECT_KEY / HITECHCLOUD_PAYCONNECT_SECRET.
package main

import (
	"context"
	"fmt"
	"log"

	payconnect "github.com/hitechcloudvn/hitechcloud-payconnect-sdk/go"
)

func main() {
	client, err := payconnect.NewClient(payconnect.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.Transactions.ListTransactions(context.Background(), nil)
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}
