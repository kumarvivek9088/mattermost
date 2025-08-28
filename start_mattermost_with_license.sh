#!/bin/bash

# Script to start Mattermost server with enterprise license

echo "🚀 Starting Mattermost Server with Enterprise License..."

# Set the license environment variable
LICENSE_FILE="/home/vivek/projects/mattermost/server/license_20_year_trial.json"
if [ ! -f "$LICENSE_FILE" ]; then
    echo "❌ License file not found at: $LICENSE_FILE"
    echo "Please run the license generation tool first:"
    echo "cd /home/vivek/projects/mattermost/license-tools && go run activate_trial_license.go"
    exit 1
fi

# Export the license
export MM_LICENSE="$(cat $LICENSE_FILE)"
echo "✅ License loaded and set as MM_LICENSE environment variable"

# Change to server directory
cd /home/vivek/projects/mattermost/server

# Build flags for development
LDFLAGS="-X 'github.com/mattermost/mattermost/server/public/model.BuildNumber=dev' \
         -X 'github.com/mattermost/mattermost/server/public/model.BuildDate=n/a' \
         -X 'github.com/mattermost/mattermost/server/public/model.BuildHash=ac3d087d2d4e6828a872b75d8198992e90ddc72d' \
         -X 'github.com/mattermost/mattermost/server/public/model.BuildHashEnterprise=none' \
         -X 'github.com/mattermost/mattermost/server/public/model.BuildEnterpriseReady=true' \
         -X 'github.com/mattermost/mattermost/server/public/model.MockCWS=false' \
         -X 'github.com/mattermost/mattermost/server/public/model.MattermostGiphySdkKey='"

echo "🔧 Starting Mattermost server..."
echo "📋 License: Enterprise Trial (20 years, 20,000 users)"
echo "🌐 Server will be available at: http://localhost:8065"
echo ""

# Start the server
go run -ldflags "$LDFLAGS" -tags sourceavailable ./cmd/mattermost server
