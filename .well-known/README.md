# Android App Links - Asset Links Configuration

This directory contains the `assetlinks.json` file required for Android App Links to work properly with deep linking.

## Files

- **assetlinks.json** - Current configuration (debug build)
- **assetlinks.production.json** - Template for production build (update with production SHA-256)

## Current Configuration

- **Package Name**: `com.agbofy.app`
- **Debug SHA-256**: `2C:B8:4C:B2:88:EA:D5:33:80:82:C9:5B:10:35:5E:81:39:FB:24:FA:70:60:A3:D5:35:EB:D7:0C:33:64:F2:EA`
- **Production SHA-256**: Not configured yet

## How to Deploy

### For Testing (Local Development with ngrok)
The `assetlinks.json` file needs to be hosted at:
```
http://api.agbofy.com/.well-known/assetlinks.json
```

Or for local IP:
```
http://192.168.1.65:8090/.well-known/assetlinks.json
```

### For Production
The file should be hosted at:
```
https://yourdomain.com/.well-known/assetlinks.json
```

## Getting Production SHA-256 Fingerprint

When you create your production keystore, get the SHA-256 fingerprint using:

```bash
# For production keystore
keytool -list -v -keystore /path/to/your/production.keystore -alias your-alias

# Or using Gradle
cd android
./gradlew signingReport
```

Then update `assetlinks.production.json` with the production SHA-256 fingerprint.

## Verification

After deploying, verify your configuration at:
https://developers.google.com/digital-asset-links/tools/generator

## Deep Link URLs

Your app handles these URLs:
- Success: `http://api.agbofy.com/unique-id-success-{paymentId}`
- Error: `http://api.agbofy.com/unique-id-error-{paymentId}`

## Important Notes

1. The `assetlinks.json` file must be accessible via HTTPS in production
2. The file must return `Content-Type: application/json`
3. No redirects should occur when accessing the file
4. The file must be accessible without authentication
