# Payment Callback URLs - Updated Configuration

## Changes Made

### **New URL Pattern**
The backend will now redirect to these URLs after Wave payment:
- **Success**: `http://api.agbofy.com/payment/success?paymentId={id}`
- **Error**: `http://api.agbofy.com/payment/error?paymentId={id}`

### **Old URL Pattern (Still Supported)**
Legacy URLs are still supported for backward compatibility:
- **Success**: `http://api.agbofy.com/unique-id-success-{paymentId}`
- **Error**: `http://api.agbofy.com/unique-id-error-{paymentId}`

## Files Updated

### 1. **PaymentScreen.dart**
```dart
// Now sends callback URLs to backend
final initiatePayload = {
  'shopId': _shopId,
  'planName': planName,
  'amount': 1,
  'phoneNumber': phoneNumber,
  'successUrl': 'http://api.agbofy.com/payment/success',
  'errorUrl': 'http://api.agbofy.com/payment/error',
};
```

### 2. **DeepLinkService.dart**
Now handles multiple URL patterns:
- `/payment/success` or `/payment/success?paymentId=xxx`
- `/payment/error` or `/payment/error?paymentId=xxx`
- `/unique-id-success-{id}` (legacy)
- `/unique-id-error-{id}` (legacy)

Payment ID can be in:
- Query parameter: `?paymentId=xxx`
- Query parameter: `?id=xxx`
- Query parameter: `?payment_id=xxx`
- URL path: `/unique-id-success-{id}`

### 3. **AndroidManifest.xml**
```xml
<data android:scheme="http"
      android:host="api.agbofy.com"
      android:pathPrefix="/payment" />
```

## Backend Requirements

Your backend must:

1. **Accept callback URLs in payment initiation**:
   ```json
   POST /subscription/payment/initiate
   {
     "shopId": "xxx",
     "planName": "Basic",
     "amount": 1,
     "phoneNumber": "+221...",
     "successUrl": "http://api.agbofy.com/payment/success",
     "errorUrl": "http://api.agbofy.com/payment/error"
   }
   ```

2. **Redirect to these URLs after Wave payment**:
   - On success: `http://api.agbofy.com/payment/success?paymentId={id}`
   - On error: `http://api.agbofy.com/payment/error?paymentId={id}`

3. **Host assetlinks.json**:
   ```
   http://api.agbofy.com/.well-known/assetlinks.json
   ```

## URL Examples

### **Success with Payment ID**
```
http://api.agbofy.com/payment/success?paymentId=abc123
```

### **Error with Payment ID**
```
http://api.agbofy.com/payment/error?paymentId=abc123
```

### **Success without Payment ID** (uses stored context)
```
http://api.agbofy.com/payment/success
```

## How It Works

1. **App initiates payment** with callback URLs
2. **Backend creates Wave payment** and stores callback URLs
3. **User completes payment** on Wave
4. **Wave notifies backend** of payment result
5. **Backend redirects browser** to success/error URL
6. **App detects deeplink** via `app_links` package
7. **DeepLinkService processes** the callback
8. **App calls backend API** to accept/reject payment
9. **Onboarding marked complete**
10. **Navigate to home screen**

## Debugging

### **Check if deeplink is detected:**
Look for these logs:
```
🔗 Received deep link: http://api.agbofy.com/payment/success?paymentId=xxx
🔗 Parsing deep link: http://api.agbofy.com/payment/success?paymentId=xxx
🔗 Host: api.agbofy.com, Port: 80, Path: /payment/success
💳 Processing payment callback: /payment/success
💳 Query parameters: {paymentId: xxx}
✅ Payment success detected
💳 Payment ID: xxx
```

### **If deeplink not detected:**
1. Check AndroidManifest.xml has correct host
2. Verify assetlinks.json is accessible
3. Ensure app is in foreground or background (not killed)
4. Check browser is redirecting to correct URL

### **Manual Testing:**
You can manually test by opening these URLs in Chrome on your phone:
```
http://api.agbofy.com/payment/success?paymentId=test123
http://api.agbofy.com/payment/error?paymentId=test123
```

The app should automatically open and process the payment.

## Asset Links File

Make sure your backend serves this file at:
```
http://api.agbofy.com/.well-known/assetlinks.json
```

Content (already created in `.well-known/assetlinks.json`):
```json
[
  {
    "relation": ["delegate_permission/common.handle_all_urls"],
    "target": {
      "namespace": "android_app",
      "package_name": "com.agbofy.app",
      "sha256_cert_fingerprints": [
        "2C:B8:4C:B2:88:EA:D5:33:80:82:C9:5B:10:35:5E:81:39:FB:24:FA:70:60:A3:D5:35:EB:D7:0C:33:64:F2:EA"
      ]
    }
  }
]
```

## Important Notes

1. **ngrok URL changes**: When ngrok restarts, update all files with new URL
2. **Payment ID optional**: App can process without payment ID if context is stored
3. **Multiple formats supported**: Both new and legacy URL patterns work
4. **Query parameters flexible**: Supports `paymentId`, `id`, or `payment_id`
