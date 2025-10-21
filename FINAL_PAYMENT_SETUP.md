# Final Payment Deeplink Setup

## How It Works

**Simple Rule**: If the backend redirects to ANY URL on the ngrok domain, the app treats it as a **successful payment**.

There are NO separate success/error URLs. The backend only redirects back to the app when payment is successful.

## Configuration

### **1. Callback URL**
The app sends this URL to the backend:
```
http://api.agbofy.com/payment/callback
```

### **2. Backend Behavior**
After Wave payment completes successfully, the backend should redirect to:
```
http://api.agbofy.com/payment/callback?paymentId={id}
```

Or any other URL on the ngrok domain - the app will treat it as success.

### **3. Payment Initiation Payload**
```json
{
  "shopId": "xxx",
  "planName": "Basic",
  "amount": 1,
  "phoneNumber": "+221...",
  "callbackUrl": "http://api.agbofy.com/payment/callback"
}
```

## App Behavior

### **When Callback is Received:**
1. App detects ANY URL from `api.agbofy.com`
2. Treats it as **payment success**
3. Extracts payment ID from:
   - Query parameter: `?paymentId=xxx`
   - Query parameter: `?id=xxx`
   - Query parameter: `?payment_id=xxx`
   - URL path: last segment
4. Calls backend API to accept payment
5. Marks onboarding as complete
6. Navigates to home screen

### **If No Payment ID Found:**
- App still processes as success
- Uses stored context (shopId + planName)
- Completes onboarding anyway

## Example URLs That Work

All of these will be treated as successful payment:

```
http://api.agbofy.com/payment/callback
http://api.agbofy.com/payment/callback?paymentId=abc123
http://api.agbofy.com/payment/success
http://api.agbofy.com/anything
http://api.agbofy.com/abc123
```

## Testing

### **Manual Test:**
Open this URL in Chrome on your phone:
```
http://api.agbofy.com/payment/callback?paymentId=test123
```

The app should:
1. Automatically open
2. Show logs indicating payment success
3. Complete onboarding
4. Navigate to home screen

### **Expected Logs:**
```
🔗 Received deep link: http://api.agbofy.com/payment/callback?paymentId=test123
🔗 Parsing deep link: http://api.agbofy.com/payment/callback?paymentId=test123
💳 Processing payment callback: /payment/callback
💳 Query parameters: {paymentId: test123}
✅ Payment callback received - treating as SUCCESS
💳 Payment ID: test123
✅ Processing successful payment: test123
✅ Accepting payment via API...
✅ Payment accepted successfully via API
💾 Saving payment information...
💾 Marking onboarding as completed...
🔄 Marking onboarding as completed...
✅ Onboarding completion flag saved: true
✅ Onboarding marked as completed
🔍 Verifying completion status: true
🔍 Final verification before navigation: true
🚀 Navigating to home screen...
✅ Navigation to home screen initiated
```

## Backend Requirements

1. **Accept `callbackUrl` in payment initiation**
2. **Redirect to callback URL after successful Wave payment**
3. **Include payment ID in URL** (optional but recommended):
   - As query parameter: `?paymentId={id}`
   - Or in path: `/payment/{id}`
4. **Host assetlinks.json** at:
   ```
   http://api.agbofy.com/.well-known/assetlinks.json
   ```

## Files Modified

1. **PaymentScreen.dart**
   - Sends single `callbackUrl` to backend
   - No separate success/error URLs

2. **DeepLinkService.dart**
   - Treats ANY callback as success
   - Flexible payment ID extraction
   - No error handling needed

3. **AndroidManifest.xml**
   - Handles all URLs from ngrok domain
   - No path restrictions

## Important Notes

1. **No Error Handling**: Since backend only redirects on success, no error URL needed
2. **Flexible URL Format**: Any URL format works - app will extract payment ID if available
3. **Context Fallback**: Even without payment ID, app can complete using stored context
4. **ngrok URL**: Remember to update when ngrok restarts

## Asset Links

Ensure your backend serves this at `/.well-known/assetlinks.json`:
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

## Summary

**Simple Flow:**
1. User pays with Wave
2. Backend redirects to: `http://api.agbofy.com/payment/callback?paymentId=xxx`
3. App opens automatically
4. App completes onboarding
5. User sees home screen with their products and store

**That's it!** No complex error handling, no multiple URLs, just one simple callback. ✅
