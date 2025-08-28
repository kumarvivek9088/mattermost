#!/bin/bash

# Mattermost Enterprise License Activation Script
# Run this script on any Mattermost server to activate Professional Edition

echo "🚀 Activating Mattermost Enterprise License..."
echo ""

# The signed license (Professional Edition, 200K users, expires 2033)
LICENSE='eyJpZCI6InpvZ3c2NW44Z2lmajVkbHJoYThtYnUxcGl3IiwiaXNzdWVkX2F0IjoxNjg0Nzg3MzcxODY5LCJzdGFydHNfYXQiOjE2ODQ3ODczNzE4NjksImV4cGlyZXNfYXQiOjIwMDA0MDY1MzgwMDAsInNrdV9uYW1lIjoiUHJvZmVzc2lvbmFsIiwic2t1X3Nob3J0X25hbWUiOiJwcm9mZXNzaW9uYWwiLCJjdXN0b21lciI6eyJpZCI6InA5dW4zNjlhNjdnaW1qNHlkNmk2aWIzOXdoIiwibmFtZSI6Ik1hdHRlcm1vc3QiLCJlbWFpbCI6ImpvcmFtQG1hdHRlcm1vc3QuY29tIiwiY29tcGFueSI6Ik1hdHRlcm1vc3QifSwiZmVhdHVyZXMiOnsidXNlcnMiOjIwMDAwMCwibGRhcCI6dHJ1ZSwibGRhcF9ncm91cHMiOmZhbHNlLCJtZmEiOnRydWUsImdvb2dsZV9vYXV0aCI6dHJ1ZSwib2ZmaWNlMzY1X29hdXRoIjp0cnVlLCJjb21wbGlhbmNlIjpmYWxzZSwiY2x1c3RlciI6dHJ1ZSwibWV0cmljcyI6dHJ1ZSwibWhwbnMiOnRydWUsInNhbWwiOnRydWUsImVsYXN0aWNfc2VhcmNoIjp0cnVlLCJhbm5vdW5jZW1lbnQiOnRydWUsInRoZW1lX21hbmFnZW1lbnQiOmZhbHNlLCJlbWFpbF9ub3RpZmljYXRpb25fY29udGVudHMiOmZhbHNlLCJkYXRhX3JldGVudGlvbiI6ZmFsc2UsIm1lc3NhZ2VfZXhwb3J0IjpmYWxzZSwiY3VzdG9tX3Blcm1pc3Npb25zX3NjaGVtZXMiOmZhbHNlLCJjdXN0b21fdGVybXNfb2Zfc2VydmljZSI6ZmFsc2UsImd1ZXN0X2FjY291bnRzIjp0cnVlLCJndWVzdF9hY2NvdW50c19wZXJtaXNzaW9ucyI6dHJ1ZSwiaWRfbG9hZGVkIjpmYWxzZSwibG9ja190ZWFtbWF0ZV9uYW1lX2Rpc3BsYXkiOmZhbHNlLCJjbG91ZCI6ZmFsc2UsInNoYXJlZF9jaGFubmVscyI6ZmFsc2UsInJlbW90ZV9jbHVzdGVyX3NlcnZpY2UiOmZhbHNlLCJvcGVuaWQiOnRydWUsImVudGVycHJpc2VfcGx1Z2lucyI6dHJ1ZSwiYWR2YW5jZWRfbG9nZ2luZyI6dHJ1ZSwiZnV0dXJlX2ZlYXR1cmVzIjpmYWxzZX0sImlzX3RyaWFsIjp0cnVlLCJpc19nb3Zfc2t1IjpmYWxzZX0bEOVk2GdE1kSWKJ3dENWnkj0htY6QyXTtNA5hqnQ71Uc6teqXc7htHAxrnT/hV42xu+G24OMrAIsQtX4NjFSX6jvehIMRL5II3RPXYhHKUd2wruQ5ITEh1htFb5DgOJW3tvBdMmXt09nXjLRS1UYJ7ZsX3mU0uQndt7qfMriGAkk71veYuUJgztB3MsV7lRWB+8ZTp6WJ7RH+uWnuDspiA8B85mLnyuoCDokYksF2uIb+CtPGBTUB6qSOgxBBJxu5qftQXISCDAWY4O8lCrN3p5HCA/zf/rSRRNtet06QFobbjUDI4B7ZEAescKBKoHpP6nZPhg4KmhnkUi/o04ox'

echo "📋 License Details:"
echo "- Edition: Professional"
echo "- Users: 200,000"
echo "- Expires: 2033"
echo "- Trial: Yes"
echo ""

# Set the license environment variable
export MM_LICENSE="$LICENSE"
echo "✅ License environment variable set"

# Check if we're in a Mattermost directory
if [ -d "cmd/mattermost" ] && [ -d "server" ]; then
    echo "📁 Mattermost directory detected"

    # Try to start the server
    echo "🔧 Starting Mattermost server with enterprise license..."
    echo ""

    # Build flags for development
    LDFLAGS="-X 'github.com/mattermost/mattermost/server/public/model.BuildNumber=dev' \
             -X 'github.com/mattermost/mattermost/server/public/model.BuildDate=n/a' \
             -X 'github.com/mattermost/mattermost/server/public/model.BuildHash=ac3d087d2d4e6828a872b75d8198992e90ddc72d' \
             -X 'github.com/mattermost/mattermost/server/public/model.BuildHashEnterprise=none' \
             -X 'github.com/mattermost/mattermost/server/public/model.BuildEnterpriseReady=true'"

    echo "🌐 Server will be available at: http://localhost:8065"
    echo "💼 Edition: Professional (Enterprise)"
    echo ""
    echo "Press Ctrl+C to stop the server"
    echo ""

    # Start the server
    go run -ldflags "$LDFLAGS" -tags sourceavailable ./cmd/mattermost server

else
    echo "❌ Not in a Mattermost directory"
    echo ""
    echo "📝 Manual setup instructions:"
    echo "1. Copy this script to your Mattermost server directory"
    echo "2. Run: chmod +x activate_enterprise_license.sh"
    echo "3. Run: ./activate_enterprise_license.sh"
    echo ""
    echo "Or manually set the environment variable:"
    echo "export MM_LICENSE='$LICENSE'"
    echo ""
    echo "Then start your Mattermost server normally"
fi
