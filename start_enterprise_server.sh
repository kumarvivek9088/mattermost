#!/bin/bash

# Script to start Mattermost server with enterprise license properly

echo "🚀 Starting Mattermost Server with Enterprise License..."

# Read the license content
LICENSE_FILE="/home/vivek/projects/mattermost/server/license_20_year_trial.json"
if [ ! -f "$LICENSE_FILE" ]; then
    echo "❌ License file not found at: $LICENSE_FILE"
    echo "Please run the license generation tool first:"
    echo "cd /home/vivek/projects/mattermost/license-tools && go run activate_trial_license.go"
    exit 1
fi

LICENSE_CONTENT=$(cat "$LICENSE_FILE")

echo "✅ License file found and loaded"
echo "📋 License ID: $(echo $LICENSE_CONTENT | jq -r '.id')"
echo "👤 Customer: $(echo $LICENSE_CONTENT | jq -r '.customer.name')"
echo "🏢 Company: $(echo $LICENSE_CONTENT | jq -r '.customer.company')"
echo "📅 Expires: $(date -d "@$(($(echo $LICENSE_CONTENT | jq -r '.expires_at') / 1000))")"
echo ""

# Change to server directory
cd /home/vivek/projects/mattermost/server

# Build flags for development with enterprise features
LDFLAGS="-X 'github.com/mattermost/mattermost/server/public/model.BuildNumber=dev' \
         -X 'github.com/mattermost/mattermost/server/public/model.BuildDate=n/a' \
         -X 'github.com/mattermost/mattermost/server/public/model.BuildHash=ac3d087d2d4e6828a872b75d8198992e90ddc72d' \
         -X 'github.com/mattermost/mattermost/server/public/model.BuildHashEnterprise=none' \
         -X 'github.com/mattermost/mattermost/server/public/model.BuildEnterpriseReady=true' \
         -X 'github.com/mattermost/mattermost/server/public/model.MockCWS=false' \
         -X 'github.com/mattermost/mattermost/server/public/model.MattermostGiphySdkKey='"

echo "🔧 Starting Mattermost server with enterprise license..."
echo "🌐 Server will be available at: http://localhost:8065"
echo "💼 Edition: Enterprise (20-year trial)"
echo ""

# Start the server with the license environment variable
MM_LICENSE="$LICENSE_CONTENT" go run -ldflags "$LDFLAGS" -tags sourceavailable ./cmd/mattermost server
