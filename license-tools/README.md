# Mattermost Enterprise Trial License Tools

This directory contains tools to generate and manage 20-year enterprise trial licenses for Mattermost.

## Files

- `activate_trial_license.go` - Generates a 20-year enterprise trial license
- `verify_license.go` - Verifies and displays license information
- `activate_license.sh` - Shell script to activate the license
- `go.mod` - Go module configuration

## Quick Start

### 1. Generate License
```bash
cd /home/vivek/projects/mattermost/license-tools
go run activate_trial_license.go
```

### 2. Activate License
```bash
./activate_license.sh
```

### 3. Verify License
```bash
go run verify_license.go
```

## License Details

The generated license includes:
- **Duration**: 20 years (expires ~2045)
- **Users**: 20,000 licensed users
- **Type**: Enterprise Trial
- **Features**: All Enterprise features enabled

## Enterprise Features Enabled

- LDAP Authentication & Groups
- SAML SSO
- Multi-Factor Authentication (MFA)
- Compliance & Auditing
- High Availability Clustering
- Advanced Metrics & Monitoring
- Elasticsearch Integration
- Data Retention Policies
- Message Export
- Guest Accounts
- Shared Channels
- Advanced Logging
- And many more...

## Activation Methods

### Method 1: Environment Variable (Recommended)
```bash
export MM_LICENSE='{"id":"...", ...}'
```

### Method 2: Config File
Add to your `config.json`:
```json
{
  "LicenseFileLocation": "/path/to/license.json"
}
```

### Method 3: License File
Copy the license to your Mattermost server directory.

## Usage with Mattermost Server

1. Generate and activate the license using the tools above
2. Start your Mattermost server with the license environment variable:
   ```bash
   export MM_LICENSE='...'
   ./bin/mattermost server
   ```

## Troubleshooting

If you encounter package conflicts, make sure you're running the tools from the `license-tools` directory, not from the main `server` directory.
