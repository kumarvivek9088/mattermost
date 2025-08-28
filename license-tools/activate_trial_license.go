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
	// Create a 20-year enterprise trial license
	license := create20YearEnterpriseTrialLicense()

	// Print license details
	fmt.Printf("Generated 20-year Enterprise Trial License:\n")
	fmt.Printf("ID: %s\n", license.Id)
	fmt.Printf("Customer: %s (%s)\n", license.Customer.Name, license.Customer.Email)
	fmt.Printf("Company: %s\n", license.Customer.Company)
	fmt.Printf("SKU: %s (%s)\n", license.SkuName, license.SkuShortName)
	fmt.Printf("Is Trial: %t\n", license.IsTrial)
	fmt.Printf("Expires At: %s\n", time.UnixMilli(license.ExpiresAt))
	fmt.Printf("Features Enabled: %d users\n", *license.Features.Users)

	// Convert license to JSON bytes for saving
	licenseBytes, err := json.Marshal(license)
	if err != nil {
		log.Fatalf("Failed to marshal license: %v", err)
	}

	// Option 1: Save to file
	licenseFile := "/home/vivek/projects/mattermost/server/license_20_year_trial.json"
	err = os.WriteFile(licenseFile, licenseBytes, 0644)
	if err != nil {
		log.Fatalf("Failed to save license to file: %v", err)
	}
	fmt.Printf("\nLicense saved to: %s\n", licenseFile)

	// Option 2: Set as environment variable (uncomment to use)
	// os.Setenv("MM_LICENSE", string(licenseBytes))
	// fmt.Printf("\nLicense set as MM_LICENSE environment variable\n")

	fmt.Printf("\nTo activate this license, you can either:\n")
	fmt.Printf("1. Copy the contents of %s to your Mattermost config\n", licenseFile)
	fmt.Printf("2. Set the MM_LICENSE environment variable\n")
	fmt.Printf("3. Use the license file path in your config\n")
}

func create20YearEnterpriseTrialLicense() *model.License {
	// Calculate expiration date (20 years from now)
	now := model.GetMillis()
	twentyYearsInMillis := int64(20 * 365 * 24 * 60 * 60 * 1000) // 20 years in milliseconds
	expiresAt := now + twentyYearsInMillis

	// Create the license
	license := &model.License{
		Id:           model.NewId(),
		IssuedAt:     now,
		StartsAt:     now,
		ExpiresAt:    expiresAt,
		IsTrial:      true,
		IsGovSku:     false,
		SkuName:      "Enterprise",
		SkuShortName: "enterprise",
		Customer: &model.Customer{
			Id:      model.NewId(),
			Name:    "Trial User",
			Email:   "trial@mattermost.com",
			Company: "Trial Company",
		},
		Features: &model.Features{},
	}

	// Set all enterprise features to enabled
	license.Features.SetDefaults()

	// Override some defaults for enterprise trial
	users := 20000 // 20,000 users for enterprise trial
	license.Features.Users = &users

	// Ensure all enterprise features are enabled
	boolTrue := true
	license.Features.LDAP = &boolTrue
	license.Features.LDAPGroups = &boolTrue
	license.Features.MFA = &boolTrue
	license.Features.GoogleOAuth = &boolTrue
	license.Features.Office365OAuth = &boolTrue
	license.Features.OpenId = &boolTrue
	license.Features.Compliance = &boolTrue
	license.Features.Cluster = &boolTrue
	license.Features.Metrics = &boolTrue
	license.Features.MHPNS = &boolTrue
	license.Features.SAML = &boolTrue
	license.Features.Elasticsearch = &boolTrue
	license.Features.EmailNotificationContents = &boolTrue
	license.Features.DataRetention = &boolTrue
	license.Features.MessageExport = &boolTrue
	license.Features.CustomPermissionsSchemes = &boolTrue
	license.Features.GuestAccounts = &boolTrue
	license.Features.GuestAccountsPermissions = &boolTrue
	license.Features.IDLoadedPushNotifications = &boolTrue
	license.Features.SharedChannels = &boolTrue
	license.Features.RemoteClusterService = &boolTrue
	license.Features.FutureFeatures = &boolTrue

	// Disable cloud features for self-hosted trial
	boolFalse := false
	license.Features.Cloud = &boolFalse

	return license
}
