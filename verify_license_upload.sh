#!/bin/bash

# Script to verify license file format before upload

echo "🔍 Verifying Mattermost Enterprise Trial License..."
echo ""

# Check if files exist
if [ ! -f "enterprise_trial_license_20_years.lic" ]; then
    echo "❌ License file (.lic) not found!"
    exit 1
fi

if [ ! -f "enterprise_trial_license_20_years.txt" ]; then
    echo "❌ License file (.txt) not found!"
    exit 1
fi

echo "✅ License files found:"
ls -la enterprise_trial_license_20_years.*

echo ""
echo "📋 License Details from .txt file:"
echo "=================================="

# Decode and show license info
LICENSE_CONTENT=$(cat enterprise_trial_license_20_years.txt)
echo "ID: $(echo $LICENSE_CONTENT | jq -r '.id')"
echo "Customer: $(echo $LICENSE_CONTENT | jq -r '.customer.name') ($(echo $LICENSE_CONTENT | jq -r '.customer.email'))"
echo "Company: $(echo $LICENSE_CONTENT | jq -r '.customer.company')"
echo "SKU: $(echo $LICENSE_CONTENT | jq -r '.sku_name') ($(echo $LICENSE_CONTENT | jq -r '.sku_short_name'))"
echo "Users: $(echo $LICENSE_CONTENT | jq -r '.features.users')"
echo "Trial: $(echo $LICENSE_CONTENT | jq -r '.is_trial')"
echo "Expires: $(date -d "@$(($(echo $LICENSE_CONTENT | jq -r '.expires_at')/1000))")"

echo ""
echo "🚀 Upload Instructions:"
echo "======================="
echo "1. Open Mattermost: http://localhost:8065"
echo "2. Go to System Console → Environment → License"
echo "3. Click 'Choose File' and select:"
echo "   - enterprise_trial_license_20_years.lic (recommended)"
echo "   - OR enterprise_trial_license_20_years.txt"
echo "4. Click 'Upload'"
echo "5. Refresh page and check 'Professional' edition"

echo ""
echo "✅ Files ready for upload!"
