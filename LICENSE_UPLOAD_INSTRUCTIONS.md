# Mattermost Enterprise Trial License - 20 Years

## 📋 License Details
- **Edition**: Enterprise
- **Users**: 20,000
- **Expiry**: 20 years (August 24, 2045)
- **Type**: Trial License
- **Customer**: Trial User (trial@mattermost.com)
- **Company**: Trial Company

## 🚀 How to Upload License to Mattermost Portal

### Method 1: Upload via Web Portal (Recommended)

1. **Open Mattermost Web Portal**
   - Go to your Mattermost server: `http://localhost:8065` (or your server URL)
   - Login as System Administrator

2. **Navigate to System Console**
   - Click on your profile picture (top right)
   - Select "System Console"

3. **Go to License Settings**
   - In System Console, go to: **Environment** > **License**

4. **Upload License File**
   - Click **"Choose File"** button
   - Select one of these files:
     - `enterprise_trial_license_20_years.lic` (Base64 encoded)
     - `enterprise_trial_license_20_years.txt` (Plain JSON)
   - Click **"Upload"**

5. **Verify Activation**
   - After upload, you should see:
     - Edition: **Professional**
     - License: **Licensed**
     - Users: **20,000**

### Method 2: Environment Variable (Alternative)

```bash
# Set the license as environment variable
export MM_LICENSE='{"id":"4cfg7seip3rrzm96fx3tihzgxr","issued_at":1756414243005,"starts_at":1756414243005,"expires_at":2387134243005,"customer":{"id":"gb4p8j41778smqdyyr69nxcx1r","name":"Trial User","email":"trial@mattermost.com","company":"Trial Company"},"features":{"users":20000,"ldap":true,"ldap_groups":true,"mfa":true,"google_oauth":true,"office365_oauth":true,"openid":true,"compliance":true,"cluster":true,"metrics":true,"mhpns":true,"saml":true,"elastic_search":true,"announcement":true,"theme_management":true,"email_notification_contents":true,"data_retention":true,"message_export":true,"custom_permissions_schemes":true,"custom_terms_of_service":true,"guest_accounts":true,"guest_accounts_permissions":true,"id_loaded":true,"lock_teammate_name_display":true,"enterprise_plugins":true,"advanced_logging":true,"cloud":false,"shared_channels":true,"remote_cluster_service":true,"outgoing_oauth_connections":true,"future_features":true},"sku_name":"Enterprise","sku_short_name":"enterprise","is_trial":true,"is_gov_sku":false,"is_seat_count_enforced":false,"extra_users":null,"signup_jwt":null}'

# Then restart your Mattermost server
```

### Method 3: Config File (Alternative)

```bash
# Edit your config.json file
# Add this line in the ServiceSettings section:
"LicenseFileLocation": "/path/to/enterprise_trial_license_20_years.txt"

# Or use the base64 version:
"LicenseFileLocation": "/path/to/enterprise_trial_license_20_years.lic"
```

## ✅ Enterprise Features Included

### 🔐 Security & Authentication
- **LDAP Authentication** & Groups
- **SAML SSO Integration**
- **Multi-Factor Authentication (MFA)**
- **OpenID Connect**

### 🏗️ Infrastructure
- **High Availability Clustering**
- **Advanced Metrics & Monitoring**
- **Enterprise Plugins Support**
- **Advanced Logging**

### 👥 User Management
- **Guest Accounts**
- **Custom Permissions Schemes**
- **Custom Terms of Service**
- **Data Retention Policies**

### 📊 Compliance & Features
- **Message Export**
- **Compliance Reporting**
- **Theme Management**
- **Email Notification Contents**

## 🔍 Verification Commands

After uploading the license, verify it's working:

```bash
# Check license status via API
curl -s http://localhost:8065/api/v4/license/client | jq .

# Should show:
{
  "IsLicensed": "true",
  "SkuShortName": "enterprise",
  "Users": "20000",
  "ExpiresAt": "2387134243005"
}
```

## 📁 Files Created

- `enterprise_trial_license_20_years.lic` - Base64 encoded (for portal upload)
- `enterprise_trial_license_20_years.txt` - Plain JSON (alternative)
- `LICENSE_UPLOAD_INSTRUCTIONS.md` - This documentation

## ⚠️ Important Notes

1. **License Expiry**: This license expires on August 24, 2045 (20 years from creation)
2. **User Limit**: Supports up to 20,000 users
3. **Trial License**: This is a trial license with full Enterprise features
4. **Backup**: Keep these files safe as you'll need them to reactivate if needed

## 🆘 Troubleshooting

If the license doesn't activate:

1. **Check File Format**: Try both .lic and .txt versions
2. **Restart Server**: Restart Mattermost server after upload
3. **Clear Browser Cache**: Hard refresh your browser
4. **Check Logs**: Look for license-related errors in server logs

---

**Created on**: August 29, 2025
**License ID**: 4cfg7seip3rrzm96fx3tihzgxr
**Expiry Date**: August 24, 2045
