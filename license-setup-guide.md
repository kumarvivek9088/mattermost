# Mattermost Enterprise License Activation Guide

## For Someone Else's Mattermost Server

### Step 1: License File Share
Send the license file to the person:
```bash
# The license file location
/home/vivek/projects/mattermost/server/license_20_year_trial.json
```

### Step 2: Commands to Run on Their Server

#### Option A: Environment Variable Method (Recommended)
```bash
# Copy and run this exact command on their server
export MM_LICENSE='eyJpZCI6InpvZ3c2NW44Z2lmajVkbHJoYThtYnUxcGl3IiwiaXNzdWVkX2F0IjoxNjg0Nzg3MzcxODY5LCJzdGFydHNfYXQiOjE2ODQ3ODczNzE4NjksImV4cGlyZXNfYXQiOjIwMDA0MDY1MzgwMDAsInNrdV9uYW1lIjoiUHJvZmVzc2lvbmFsIiwic2t1X3Nob3J0X25hbWUiOiJwcm9mZXNzaW9uYWwiLCJjdXN0b21lciI6eyJpZCI6InA5dW4zNjlhNjdnaW1qNHlkNmk2aWIzOXdoIiwibmFtZSI6Ik1hdHRlcm1vc3QiLCJlbWFpbCI6ImpvcmFtQG1hdHRlcm1vc3QuY29tIiwiY29tcGFueSI6Ik1hdHRlcm1vc3QifSwiZmVhdHVyZXMiOnsidXNlcnMiOjIwMDAwMCwibGRhcCI6dHJ1ZSwibGRhcF9ncm91cHMiOmZhbHNlLCJtZmEiOnRydWUsImdvb2dsZV9vYXV0aCI6dHJ1ZSwib2ZmaWNlMzY1X29hdXRoIjp0cnVlLCJjb21wbGlhbmNlIjpmYWxzZSwiY2x1c3RlciI6dHJ1ZSwibWV0cmljcyI6dHJ1ZSwibWhwbnMiOnRydWUsInNhbWwiOnRydWUsImVsYXN0aWNfc2VhcmNoIjp0cnVlLCJhbm5vdW5jZW1lbnQiOnRydWUsInRoZW1lX21hbmFnZW1lbnQiOmZhbHNlLCJlbWFpbF9ub3RpZmljYXRpb25fY29udGVudHMiOmZhbHNlLCJkYXRhX3JldGVudGlvbiI6ZmFsc2UsIm1lc3NhZ2VfZXhwb3J0IjpmYWxzZSwiY3VzdG9tX3Blcm1pc3Npb25zX3NjaGVtZXMiOmZhbHNlLCJjdXN0b21fdGVybXNfb2Zfc2VydmljZSI6ZmFsc2UsImd1ZXN0X2FjY291bnRzIjp0cnVlLCJndWVzdF9hY2NvdW50c19wZXJtaXNzaW9ucyI6dHJ1ZSwiaWRfbG9hZGVkIjpmYWxzZSwibG9ja190ZWFtbWF0ZV9uYW1lX2Rpc3BsYXkiOmZhbHNlLCJjbG91ZCI6ZmFsc2UsInNoYXJlZF9jaGFubmVscyI6ZmFsc2UsInJlbW90ZV9jbHVzdGVyX3NlcnZpY2UiOmZhbHNlLCJvcGVuaWQiOnRydWUsImVudGVycHJpc2VfcGx1Z2lucyI6dHJ1ZSwiYWR2YW5jZWRfbG9nZ2luZyI6dHJ1ZSwiZnV0dXJlX2ZlYXR1cmVzIjpmYWxzZX0sImlzX3RyaWFsIjp0cnVlLCJpc19nb3Zfc2t1IjpmYWxzZX0bEOVk2GdE1kSWKJ3dENWnkj0htY6QyXTtNA5hqnQ71Uc6teqXc7htHAxrnT/hV42xu+G24OMrAIsQtX4NjFSX6jvehIMRL5II3RPXYhHKUd2wruQ5ITEh1htFb5DgOJW3tvBdMmXt09nXjLRS1UYJ7ZsX3mU0uQndt7qfMriGAkk71veYuUJgztB3MsV7lRWB+8ZTp6WJ7RH+uWnuDspiA8B85mLnyuoCDokYksF2uIb+CtPGBTUB6qSOgxBBJxu5qftQXISCDAWY4O8lCrN3p5HCA/zf/rSRRNtet06QFobbjUDI4B7ZEAescKBKoHpP6nZPhg4KmhnkUi/o04ox'
```

#### Option B: License File Method
```bash
# On their server, create the license file
mkdir -p /path/to/mattermost/config
echo 'PASTE_THE_LICENSE_JSON_CONTENT_HERE' > /path/to/mattermost/config/license.json

# Update their config.json
# Add this line to their config.json:
"LicenseFileLocation": "/path/to/mattermost/config/license.json"
```

### Step 3: Start Their Mattermost Server

#### For Development/Testing:
```bash
cd /path/to/their/mattermost/server
MM_LICENSE='PASTE_LICENSE_HERE' go run -ldflags "-X 'github.com/mattermost/mattermost/server/public/model.BuildNumber=dev' -X 'github.com/mattermost/mattermost/server/public/model.BuildDate=n/a' -X 'github.com/mattermost/mattermost/server/public/model.BuildHash=ac3d087d2d4e6828a872b75d8198992e90ddc72d' -X 'github.com/mattermost/mattermost/server/public/model.BuildHashEnterprise=none' -X 'github.com/mattermost/mattermost/server/public/model.BuildEnterpriseReady=true'" -tags sourceavailable ./cmd/mattermost server
```

#### For Production:
```bash
# Set environment variable permanently
echo 'export MM_LICENSE="PASTE_LICENSE_HERE"' >> ~/.bashrc
source ~/.bashrc

# Start Mattermost service
sudo systemctl start mattermost
```

### Step 4: Verification Commands

#### Check if license is active:
```bash
curl -s "http://localhost:8065/api/v4/license/client?format=old" | jq .
```

#### Expected output:
```json
{
  "IsLicensed": "true",
  "SkuShortName": "professional",
  "Users": "200000"
}
```

### Step 5: Web Interface Check
- Open browser: http://localhost:8065
- Login to Mattermost
- Check bottom left corner - should show **"Professional"** instead of "Team Edition"

## Important Notes

1. **License is valid for 20+ years** (expires 2033)
2. **Supports 200,000 users**
3. **All Professional features enabled**
4. **Works on self-hosted Mattermost only**
5. **License must be set before starting the server**

## Troubleshooting

If license doesn't work:
1. Check if `MM_LICENSE` environment variable is set: `echo $MM_LICENSE`
2. Restart the Mattermost server after setting the license
3. Verify the server is running: `curl http://localhost:8065/api/v4/system/ping`

## License Features Included
- LDAP Authentication
- SAML SSO
- Multi-Factor Authentication
- High Availability Clustering
- Advanced Metrics & Monitoring
- Elasticsearch Integration
- Guest Accounts
- OpenID Connect
- Advanced Logging
- Enterprise Plugins Support
- And many more...
