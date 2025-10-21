# Deep Link Payment Flow - Complete Guide

## Overview
This document explains how the Wave payment deeplink integration works in the Agbofy app.

## Payment Flow

### 1. **User Initiates Payment**
- User reaches the Payment Screen (Step 21 of onboarding)
- Clicks "Payer avec Wave" button
- App calls backend API to initiate payment

### 2. **Payment Initiation**
```dart
// PaymentScreen.dart
final response = await _apiProvider.initiatePayment(initiatePayload);
```

Backend returns:
- `paymentId`: Unique payment identifier
- `wavePaymentUrl`: Wave payment page URL

### 3. **Deeplink URLs Created**
```dart
errorUrl = "http://api.agbofy.com/unique-id-error-{paymentId}";
successUrl = "http://api.agbofy.com/unique-id-success-{paymentId}";
```

### 4. **Payment Context Stored**
```dart
_deepLinkService.setPaymentContext(_shopId!, planName);
```

This stores:
- `shopId`: For backend API call
- `planName`: For payment acceptance

### 5. **Browser Opens**
- Wave payment URL opens in external browser
- User completes payment on Wave platform

### 6. **Wave Redirects**
After payment completion, Wave redirects to one of:
- **Success**: `http://api.agbofy.com/unique-id-success-{paymentId}`
- **Error**: `http://api.agbofy.com/unique-id-error-{paymentId}`

### 7. **App Detects Deeplink**
```dart
// DeepLinkService.dart
_appLinks.uriLinkStream.listen((Uri uri) {
  _handleDeepLink(uri.toString());
});
```

### 8. **Payment Processing**

#### **On Success:**
1. Extract `paymentId` from URL path
2. Call backend API: `acceptPayment(paymentId, shopId, planName)`
3. Mark onboarding as completed:
   ```dart
   await _onboardingService.setPaymentMethod('Wave');
   await _onboardingService.setPaymentCompleted(true);
   await _onboardingService.setCurrentStep(22);
   await _onboardingService.markOnboardingCompleted();
   ```
4. Navigate to home screen:
   ```dart
   _navigationService.navigatorKey.currentState?.pushNamedAndRemoveUntil(
     RouterGenerator.homeRoute,
     (route) => false, // Remove all previous routes
   );
   ```
5. Show success message

#### **On Error:**
1. Extract `paymentId` from URL path
2. Call backend API: `rejectPayment(paymentId, reason)`
3. Navigate back to payment screen for retry
4. Show error message

## Key Components

### **1. AndroidManifest.xml**
```xml
<intent-filter android:autoVerify="true">
    <action android:name="android.intent.action.VIEW" />
    <category android:name="android.intent.category.DEFAULT" />
    <category android:name="android.intent.category.BROWSABLE" />
    <data android:scheme="http"
          android:host="api.agbofy.com" />
</intent-filter>
```

### **2. DeepLinkService**
- Listens for incoming deeplinks
- Parses payment result from URL
- Calls backend APIs
- Manages navigation

### **3. PaymentScreen**
- Initiates payment
- Sets payment context
- Opens Wave payment URL

### **4. OnboardingService**
- Stores onboarding state
- Marks completion flag
- Persists data locally

## Onboarding Completion

When payment succeeds, the following happens:

1. **Payment marked as completed**
   ```dart
   _onboardingService.setPaymentCompleted(true);
   ```

2. **Onboarding marked as done**
   ```dart
   _onboardingService.markOnboardingCompleted();
   ```
   This sets a persistent flag in Hive storage that prevents onboarding from showing again.

3. **Navigate to home screen**
   ```dart
   pushNamedAndRemoveUntil(RouterGenerator.homeRoute, (route) => false);
   ```
   This clears the navigation stack and goes to home screen.

4. **User sees home screen**
   - Onboarding won't show again on app restart
   - User can access their shop/boutique

## Testing

### **Test Success Flow:**
1. Run the app
2. Complete onboarding until payment screen
3. Click "Payer avec Wave"
4. In browser, manually navigate to:
   ```
   http://api.agbofy.com/unique-id-success-{paymentId}
   ```
5. App should automatically:
   - Accept payment via API
   - Mark onboarding complete
   - Navigate to home screen

### **Test Error Flow:**
1. Follow steps 1-3 above
2. In browser, manually navigate to:
   ```
   http://api.agbofy.com/unique-id-error-{paymentId}
   ```
3. App should automatically:
   - Reject payment via API
   - Return to payment screen
   - Show error message

## Backend Requirements

Your backend must:

1. **Host assetlinks.json** at:
   ```
   http://api.agbofy.com/.well-known/assetlinks.json
   ```

2. **Handle payment callbacks** and redirect to:
   - Success: `http://api.agbofy.com/unique-id-success-{paymentId}`
   - Error: `http://api.agbofy.com/unique-id-error-{paymentId}`

3. **Provide APIs**:
   - `POST /api/payments/initiate` - Initiate payment
   - `POST /api/payments/{id}/accept` - Accept payment
   - `POST /api/payments/{id}/reject` - Reject payment

## Troubleshooting

### **Deeplink not detected:**
- Check AndroidManifest.xml has correct host
- Verify assetlinks.json is accessible
- Check app is installed and not in background kill state

### **Payment not completing:**
- Check backend API responses
- Verify payment context is set correctly
- Check logs for API errors

### **Onboarding shows again:**
- Verify `markOnboardingCompleted()` is called
- Check Hive storage is persisting data
- Ensure navigation clears stack properly

## Important Notes

1. **ngrok URL changes**: When ngrok restarts, update:
   - AndroidManifest.xml
   - DeepLinkService.dart
   - PaymentScreen.dart
   - README.md

2. **Production**: Replace ngrok URL with your production domain

3. **HTTPS**: Production must use HTTPS for assetlinks.json

4. **No back button**: After successful payment, user cannot go back to onboarding
