#!/bin/bash

# Quick activation script for Mattermost Enterprise License

echo "🚀 Activating Mattermost Enterprise License..."

# Read the license from file
LICENSE_FILE="/home/vivek/projects/mattermost/server/license_20_year_trial.json"
if [ ! -f "$LICENSE_FILE" ]; then
    echo "❌ License file not found!"
    exit 1
fi

LICENSE_CONTENT=$(cat "$LICENSE_FILE")

echo "✅ License loaded successfully"
echo "📋 Starting server with Professional Edition..."

# Change to server directory
cd /home/vivek/projects/mattermost/server

# Set license and start server in one command
MM_LICENSE="$LICENSE_CONTENT" go run -ldflags "-X 'github.com/mattermost/mattermost/server/public/model.BuildNumber=dev' -X 'github.com/mattermost/mattermost/server/public/model.BuildDate=n/a' -X 'github.com/mattermost/mattermost/server/public/model.BuildHash=ac3d087d2d4e6828a872b75d8198992e90ddc72d' -X 'github.com/mattermost/mattermost/server/public/model.BuildHashEnterprise=none' -X 'github.com/mattermost/mattermost/server/public/model.BuildEnterpriseReady=true'" -tags sourceavailable ./cmd/mattermost server
