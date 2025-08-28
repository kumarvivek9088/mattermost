#!/bin/bash

# Script to activate the 20-year enterprise trial license

echo "Activating 20-year Enterprise Trial License for Mattermost..."

# Check if license file exists
LICENSE_FILE="/home/vivek/projects/mattermost/server/license_20_year_trial.json"
if [ ! -f "$LICENSE_FILE" ]; then
    echo "License file not found. Generating new license..."
    cd /home/vivek/projects/mattermost/license-tools
    go run activate_trial_license.go
fi

# Read the license content
LICENSE_CONTENT=$(cat "$LICENSE_FILE")

echo "License loaded successfully."
echo ""

# Option 1: Set as environment variable (recommended for testing)
echo "Option 1: Setting as environment variable (recommended for testing)"
echo "Run the following command in your terminal:"
echo "export MM_LICENSE='$LICENSE_CONTENT'"
echo ""

# Option 2: Update config file
CONFIG_FILE="/home/vivek/projects/mattermost/server/config/config.json"
if [ -f "$CONFIG_FILE" ]; then
    echo "Option 2: Update config file"
    echo "You can add the following to your config.json:"
    echo "\"LicenseFileLocation\": \"$LICENSE_FILE\""
    echo ""
fi

# Option 3: Copy to standard location
STANDARD_LOCATION="/home/vivek/projects/mattermost/server/license.txt"
echo "Option 3: Copy to standard location"
cp "$LICENSE_FILE" "$STANDARD_LOCATION"
echo "License copied to: $STANDARD_LOCATION"
echo ""

echo "To start Mattermost with the license:"
echo "1. Set the environment variable: export MM_LICENSE='$(cat $LICENSE_FILE)'"
echo "2. Or copy the license to your Mattermost config directory"
echo "3. Restart your Mattermost server"
echo ""

echo "License Details:"
echo "- Expires: $(date -d "@$(( $(date +%s) + 20*365*24*3600 ))")"
echo "- Users: 20,000"
echo "- All Enterprise features enabled"
echo "- Trial license (no cost)"

echo ""
echo "To verify your license, run:"
echo "cd /home/vivek/projects/mattermost/license-tools && go run verify_license.go"
