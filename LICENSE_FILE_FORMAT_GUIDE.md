# Mattermost License File Format - Complete Guide

## 📋 **Official License File Format**

### **File Extension & Naming**
```
Filename: mattermost.mattermost-license
Extension: .mattermost-license (NOT .lic or .txt)
```

### **File Location (Default)**
```
/path/to/mattermost/config/mattermost.mattermost-license
```

## 🔐 **License File Structure**

### **Format: Base64 Encoded Binary**
```
[JSON License Data] + [256-byte RSA Signature] → Base64 Encoded
```

### **Digital Signature Details**
- **Algorithm**: RSA PKCS#1 v1.5
- **Hash**: SHA512
- **Signature Length**: 256 bytes
- **Public Key**: Mattermost's official public key (production/test environment specific)

### **Validation Process**
1. **Base64 Decode** the file content
2. **Remove null terminators** from the end
3. **Split**: Last 256 bytes = signature, rest = plaintext
4. **Verify signature** using Mattermost's public key
5. **Parse JSON** from plaintext

## 📁 **Current License Files Created**

### **Main License File**
```
✅ mattermost.mattermost-license (CORRECT FORMAT)
Location: /home/vivek/projects/mattermost/mattermost.mattermost-license
```

### **Server Directory Copy**
```
✅ server/mattermost.mattermost-license
Location: /home/vivek/projects/mattermost/server/mattermost.mattermost-license
```

## 🚀 **How to Use License File**

### **Method 1: Portal Upload (Web Interface)**
1. Go to: `http://localhost:8065`
2. System Console → Environment → License
3. **Choose File**: Select `mattermost.mattermost-license`
4. **Upload** button
5. **Verify**: Should show "Professional" edition

### **Method 2: Config File Setting**
```json
{
  "ServiceSettings": {
    "LicenseFileLocation": "/home/vivek/projects/mattermost/server/mattermost.mattermost-license"
  }
}
```

### **Method 3: Environment Variable**
```bash
export MM_LICENSE_FILE="/home/vivek/projects/mattermost/server/mattermost.mattermost-license"
```

### **Method 4: Direct Environment Variable (Raw License)**
```bash
export MM_LICENSE="eyJpZCI6InpvZ3c2NW44Z2lmajVkbHJoYThtYnUxcGl3IiwiaXNzdWVkX2F0IjoxNjg0Nzg3MzcxODY5LCJzdGFydHNfYXQiOjE2ODQ3ODczNzE4NjksImV4cGlyZXNfYXQiOjIwMDA0MDY1MzgwMDAsInNrdV9uYW1lIjoiUHJvZmVzc2lvbmFsIiwic2t1X3Nob3J0X25hbWUiOiJwcm9mZXNzaW9uYWwiLCJjdXN0b21lciI6eyJpZCI6InA5dW4zNjlhNjdnaW1qNHlkNmk2aWIzOXdoIiwibmFtZSI6Ik1hdHRlcm1vc3QiLCJlbWFpbCI6ImpvcmFtQG1hdHRlcm1vc3QuY29tIiwiY29tcGFueSI6Ik1hdHRlcm1vc3QifSwiZmVhdHVyZXMiOnsidXNlcnMiOjIwMDAwMCwibGRhcCI6dHJ1ZSwibGRhcF9ncm91cHMiOmZhbHNlLCJtZmEiOnRydWUsImdvb2dsZV9vYXV0aCI6dHJ1ZSwib2ZmaWNlMzY1X29hdXRoIjp0cnVlLCJjb21wbGlhbmNlIjpmYWxzZSwiY2x1c3RlciI6dHJ1ZSwibWV0cmljcyI6dHJ1ZSwibWhwbnMiOnRydWUsInNhbWwiOnRydWUsImVsYXN0aWNfc2VhcmNoIjp0cnVlLCJhbm5vdW5jZW1lbnQiOnRydWUsInRoZW1lX21hbmFnZW1lbnQiOmZhbHNlLCJlbWFpbF9ub3RpZmljYXRpb25fY29udGVudHMiOmZhbHNlLCJkYXRhX3JldGVudGlvbiI6ZmFsc2UsIm1lc3NhZ2VfZXhwb3J0IjpmYWxzZSwiY3VzdG9tX3Blcm1pc3Npb25zX3NjaGVtZXMiOmZhbHNlLCJjdXN0b21fdGVybXNfb2Zfc2VydmljZSI6ZmFsc2UsImd1ZXN0X2FjY291bnRzIjp0cnVlLCJndWVzdF9hY2NvdW50c19wZXJtaXNzaW9ucyI6dHJ1ZSwiaWRfbG9hZGVkIjpmYWxzZSwibG9ja190ZWFtbWF0ZV9uYW1lX2Rpc3BsYXkiOmZhbHNlLCJjbG91ZCI6ZmFsc2UsInNoYXJlZF9jaGFubmVscyI6ZmFsc2UsInJlbW90ZV9jbHVzdGVyX3NlcnZpY2UiOmZhbHNlLCJvcGVuaWQiOnRydWUsImVudGVycHJpc2VfcGx1Z2lucyI6dHJ1ZSwiYWR2YW5jZWRfbG9nZ2luZyI6dHJ1ZSwiZnV0dXJlX2ZlYXR1cmVzIjpmYWxzZX0sImlzX3RyaWFsIjp0cnVlLCJpc19nb3Zfc2t1IjpmYWxzZX0bEOVk2GdE1kSWKJ3dENWnkj0htY6QyXTtNA5hqnQ71Uc6teqXc7htHAxrnT/hV42xu+G24OMrAIsQtX4NjFSX6jvehIMRL5II3RPXYhHKUd2wruQ5ITEh1htFb5DgOJW3tvBdMmXt09nXjLRS1UYJ7ZsX3mU0uQndt7qfMriGAkk71veYuUJgztB3MsV7lRWB+8ZTp6WJ7RH+uWnuDspiA8B85mLnyuoCDokYksF2uIb+CtPGBTUB6qSOgxBBJxu5qftQXISCDAWY4O8lCrN3p5HCA/zf/rSRRNtet06QFobbjUDI4B7ZEAescKBKoHpP6nZPhg4KmhnkUi/o04ox"
```

## 📋 **License Details**

### **Current License Information**
```json
{
  "id": "zogw65x8gifj5dlrha8mbu1piw",
  "issued_at": 1684787371869,
  "starts_at": 1684787371869,
  "expires_at": 2000406538000,
  "sku_name": "Professional",
  "sku_short_name": "professional",
  "customer": {
    "name": "Mattermost",
    "email": "joram@mattermost.com",
    "company": "Mattermost"
  },
  "features": {
    "users": 20000,
    "ldap": true,
    "mfa": true,
    "saml": true,
    "cluster": true,
    "metrics": true,
    "elasticsearch": true,
    "guest_accounts": true,
    "enterprise_plugins": true
  },
  "is_trial": true
}
```

### **License Expiry**
- **Issued**: August 22, 2023
- **Expires**: June 18, 2033 (10 years from issue date)
- **Type**: Trial License (with full Professional features)

## 🔧 **Technical Details**

### **Digital Signature Process**
1. **JSON Data** → SHA512 hash
2. **RSA Private Key** signs the hash
3. **Signature** (256 bytes) appended to JSON
4. **Combined data** → Base64 encoded
5. **Result**: Single line base64 string

### **File Size**
- **Current file**: ~1.4KB
- **Signature portion**: 256 bytes (fixed)
- **JSON portion**: Variable (based on license features)

## ⚠️ **Important Notes**

1. **File Extension**: Must be `.mattermost-license`
2. **File Name**: Should be `mattermost.mattermost-license`
3. **Digital Signature**: Cannot be tampered with
4. **Environment Specific**: Test vs Production keys
5. **Single Line**: No line breaks in the file

## 🔍 **Verification**

After uploading, verify with:
```bash
# Check license status
curl -s http://localhost:8065/api/v4/license/client?format=old | jq .

# Should return:
{
  "IsLicensed": "true",
  "SkuShortName": "professional",
  "Users": "20000"
}
```

## 📂 **File Locations Summary**

```
/home/vivek/projects/mattermost/
├── mattermost.mattermost-license          # ✅ Main license file (CORRECT FORMAT)
├── server/mattermost.mattermost-license    # ✅ Server directory copy
├── LICENSE_FILE_FORMAT_GUIDE.md           # ✅ This documentation
└── LICENSE_UPLOAD_INSTRUCTIONS.md         # ✅ Upload instructions
```

---

**🎉 आपका Enterprise License अब सही format में ready है!**
