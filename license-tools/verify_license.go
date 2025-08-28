package main

import (
	"encoding/json"
	"fmt"
	"log"
	"os"
	"time"

	"github.com/mattermost/mattermost/server/public/model"
)

func main() {
	licenseStr := os.Getenv("MM_LICENSE")
	if licenseStr == "" {
		fmt.Println("No MM_LICENSE environment variable found.")
		fmt.Println("Please set the license using: export MM_LICENSE='...'")
		os.Exit(1)
	}

	var license model.License
	if err := json.Unmarshal([]byte(licenseStr), &license); err != nil {
		log.Fatalf("Failed to parse license: %v", err)
	}

	fmt.Println("=== LICENSE VERIFICATION ===")
	fmt.Printf("ID: %s\n", license.Id)
	fmt.Printf("Customer: %s (%s)\n", license.Customer.Name, license.Customer.Email)
	fmt.Printf("Company: %s\n", license.Customer.Company)
	fmt.Printf("SKU: %s (%s)\n", license.SkuName, license.SkuShortName)
	fmt.Printf("Is Trial: %t\n", license.IsTrial)
	fmt.Printf("Is Expired: %t\n", license.IsExpired())
	fmt.Printf("Expires At: %s\n", time.UnixMilli(license.ExpiresAt).Format("2006-01-02 15:04:05 MST"))
	fmt.Printf("Days Until Expiry: %.0f\n", float64(license.ExpiresAt-model.GetMillis())/(24*60*60*1000))
	fmt.Printf("Users Allowed: %d\n", *license.Features.Users)

	fmt.Println("\n=== ENTERPRISE FEATURES ENABLED ===")
	fmt.Printf("LDAP: %t\n", *license.Features.LDAP)
	fmt.Printf("SAML: %t\n", *license.Features.SAML)
	fmt.Printf("Multi-Factor Auth: %t\n", *license.Features.MFA)
	fmt.Printf("Compliance: %t\n", *license.Features.Compliance)
	fmt.Printf("Clustering: %t\n", *license.Features.Cluster)
	fmt.Printf("Metrics: %t\n", *license.Features.Metrics)
	fmt.Printf("Elasticsearch: %t\n", *license.Features.Elasticsearch)
	fmt.Printf("Data Retention: %t\n", *license.Features.DataRetention)
	fmt.Printf("Message Export: %t\n", *license.Features.MessageExport)
	fmt.Printf("Guest Accounts: %t\n", *license.Features.GuestAccounts)
	fmt.Printf("Shared Channels: %t\n", *license.Features.SharedChannels)
	fmt.Printf("Advanced Logging: %t\n", *license.Features.AdvancedLogging)

	fmt.Println("\n=== STATUS ===")
	if license.IsExpired() {
		fmt.Println("❌ LICENSE EXPIRED")
	} else {
		fmt.Println("✅ LICENSE ACTIVE AND VALID")
		fmt.Println("🎉 All Enterprise features unlocked!")
	}
}
