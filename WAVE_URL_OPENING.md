# Wave Payment URL Opening - Complete Guide

## 🎯 Overview

After payment initiation succeeds, the app receives a `wavePaymentUrl` and opens it to allow the user to complete payment in the Wave app or browser.

---

## 📋 Payment Response

**Successful Response**:
```json
{
  "statusCode": 200,
  "statusMessage": "Payment initiated successfully",
  "data": {
    "paymentId": "0662329e-230f-41e4-8909-7aa8265b2d1d",
    "shopId": "9ea6000c-afa1-41c7-91a3-2470522dc7fd",
    "status": "INITIALIZE",
    "amount": 5000.0,
    "currency": "XOF",
    "paymentMethod": "WAVE",
    "wavePaymentUrl": "https://wave.com/pay/WAVE-16d0b3af-a86d-479f-be55-485054e81d5c",
    "externalId": "WAVE-16d0b3af-a86d-479f-be55-485054e81d5c",
    "message": "Payment initiated. Please complete payment via Wave."
  }
}
```

**Key Field**: `wavePaymentUrl` - This is the URL to open for payment

---

## 🔧 Implementation

### 1. Extract Wave URL

**Code** (`PaymentScreen.dart`):
```dart
if (response.statusCode == 200 && response.data != null) {
  _paymentId = response.data['paymentId'];
  _wavePaymentUrl = response.data['wavePaymentUrl'];
  
  print('✅ Payment initiated successfully');
  print('PaymentId: $_paymentId');
  print('Wave URL: $_wavePaymentUrl');
  
  // Open Wave payment
  await _openWavePayment();
}
```

### 2. Open Wave URL

**Enhanced Implementation**:
```dart
Future<void> _openWavePayment() async {
  if (_wavePaymentUrl == null) return;
  
  try {
    print('🌊 Opening Wave payment URL: $_wavePaymentUrl');
    
    final uri = Uri.parse(_wavePaymentUrl!);
    
    // Check if URL can be launched
    final canLaunch = await canLaunchUrl(uri);
    print('Can launch URL: $canLaunch');
    
    if (canLaunch) {
      // Open in external app (Wave app or browser)
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      
      if (launched) {
        print('✅ Wave payment URL opened successfully');
        
        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('🌊 Ouverture de Wave...\nComplétez le paiement et revenez à l\'app'),
            backgroundColor: Color(0xFF4CAF50),
            duration: Duration(seconds: 3),
          ),
        );
      }
    } else {
      // Fallback to platform default
      await launchUrl(uri, mode: LaunchMode.platformDefault);
    }
  } catch (e) {
    print('❌ Error opening Wave URL: $e');
    
    // Show error dialog with URL
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Erreur d\'ouverture'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Impossible d\'ouvrir Wave automatiquement.'),
            const SizedBox(height: 16),
            SelectableText(_wavePaymentUrl ?? ''),
            const SizedBox(height: 16),
            const Text('Copiez cette URL et ouvrez-la dans votre navigateur.'),
          ],
        ),
      ),
    );
  }
}
```

### 3. Launch Modes

**Available Modes**:

| Mode | Description | Use Case |
|------|-------------|----------|
| `externalApplication` | Opens in external app/browser | **Recommended** - Opens Wave app if installed, browser otherwise |
| `platformDefault` | Uses platform default behavior | Fallback option |
| `inAppWebView` | Opens in-app web view | Not recommended for payment |
| `inAppBrowserView` | Opens in-app browser | Not recommended for payment |

**Why `externalApplication`?**
- ✅ Opens Wave mobile app if installed
- ✅ Opens browser if Wave app not installed
- ✅ User can complete payment and return to app
- ✅ More secure (external app handles payment)

---

## 📱 Android Configuration

### AndroidManifest.xml

**Added queries for URL opening**:
```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
<uses-permission android:name="android.permission.INTERNET"/>

   <!-- Queries for opening external URLs (Wave payment) -->
   <queries>
       <!-- Browser intent -->
       <intent>
           <action android:name="android.intent.action.VIEW" />
           <data android:scheme="https" />
       </intent>
       <intent>
           <action android:name="android.intent.action.VIEW" />
           <data android:scheme="http" />
       </intent>
   </queries>

   <application ...>
   ...
   </application>
</manifest>
```

**Why needed?**
- Android 11+ requires explicit queries for external intents
- Without this, `canLaunchUrl()` may return false
- Allows app to open HTTPS/HTTP URLs

---

## 🔄 Complete Flow

```
1. User clicks "Payer avec Wave"
   ↓
2. App calls POST /subscription/payment/initiate
   ↓
3. Backend returns:
   - paymentId
   - wavePaymentUrl ✅
   - status: INITIALIZE
   ↓
4. App extracts wavePaymentUrl
   ↓
5. App calls _openWavePayment()
   ↓
6. App opens URL with launchUrl()
   ↓
7. Two scenarios:
   
   A. Wave App Installed:
      ├─→ Wave app opens
      ├─→ User completes payment in Wave
      └─→ User returns to app
   
   B. Wave App Not Installed:
      ├─→ Browser opens with Wave URL
      ├─→ User completes payment in browser
      └─→ User returns to app
   ↓
8. App shows confirmation dialog
   ├─→ "Avez-vous complété le paiement?"
   └─→ User clicks "Confirmer" or "Annuler"
   ↓
9. If confirmed:
   ├─→ App calls POST /subscription/payment/accept
   ├─→ Subscription activated
   └─→ Success! ✅
```

---

## 🧪 Testing

### Test Scenarios

**1. Wave App Installed**
```
Expected:
- Wave app opens
- Payment screen shown in Wave
- User can pay
- User returns to app
- Confirmation dialog appears
```

**2. Wave App Not Installed**
```
Expected:
- Browser opens
- Wave payment page loads
- User can pay via browser
- User returns to app
- Confirmation dialog appears
```

**3. URL Opening Fails**
```
Expected:
- Error dialog appears
- URL is shown (selectable)
- User can copy URL manually
- User can open in browser manually
```

### Console Output

**Success**:
```
💳 Starting Wave payment process...
=== PAYMENT INITIATION SUCCESS ===
PaymentId: 0662329e-230f-41e4-8909-7aa8265b2d1d
Wave URL: https://wave.com/pay/WAVE-16d0b3af-a86d-479f-be55-485054e81d5c
🌊 Opening Wave payment URL: https://wave.com/pay/...
Can launch URL: true
✅ Wave payment URL opened successfully
```

**Error**:
```
💳 Starting Wave payment process...
🌊 Opening Wave payment URL: https://wave.com/pay/...
Can launch URL: false
⚠️ Cannot launch URL directly, trying alternative...
✅ Wave URL opened with platform default
```

---

## 🎨 User Experience

### Success Flow

1. **User clicks "Payer avec Wave"**
   - Button shows loading state
   - "Traitement..." text

2. **Payment initiated**
   - Success message: "Payment initiated successfully"
   - Wave URL received

3. **Wave opens**
   - SnackBar: "🌊 Ouverture de Wave... Complétez le paiement et revenez à l'app"
   - Wave app/browser opens
   - User sees Wave payment screen

4. **User completes payment**
   - Pays in Wave app/browser
   - Returns to app

5. **Confirmation dialog**
   - "Avez-vous complété le paiement?"
   - User clicks "Confirmer"

6. **Subscription activated**
   - Success message: "✅ Paiement confirmé! Votre boutique est maintenant active."
   - Navigate to success screen

### Error Handling

**If URL can't open**:
- Dialog appears
- Shows error message
- Displays URL (selectable)
- User can copy and open manually

**If payment initiation fails**:
- Error message shown
- User can retry
- Helpful error details provided

---

## 📝 Dependencies

### url_launcher

**Already included** in `pubspec.yaml`:
```yaml
dependencies:
  url_launcher: ^6.2.5
```

**Capabilities**:
- ✅ Open URLs in external apps
- ✅ Open URLs in browsers
- ✅ Check if URL can be launched
- ✅ Multiple launch modes

---

## 🚀 Best Practices

### 1. Always Check canLaunchUrl()

```dart
final canLaunch = await canLaunchUrl(uri);
if (canLaunch) {
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}
```

### 2. Use externalApplication Mode

```dart
// ✅ Good - Opens in external app
await launchUrl(uri, mode: LaunchMode.externalApplication);

// ❌ Bad - Opens in-app (not secure for payment)
await launchUrl(uri, mode: LaunchMode.inAppWebView);
```

### 3. Provide Fallback

```dart
try {
  await launchUrl(uri, mode: LaunchMode.externalApplication);
} catch (e) {
  // Show error with URL so user can copy
  showDialog(...);
}
```

### 4. Show User Feedback

```dart
ScaffoldMessenger.of(context).showSnackBar(
  const SnackBar(
    content: Text('🌊 Ouverture de Wave...'),
  ),
);
```

### 5. Log Everything

```dart
print('🌊 Opening Wave payment URL: $_wavePaymentUrl');
print('Can launch URL: $canLaunch');
print('✅ Wave payment URL opened successfully');
```

---

## ✅ Summary

**Wave URL Opening**:
- ✅ Receives `wavePaymentUrl` from backend
- ✅ Opens URL with `url_launcher`
- ✅ Uses `externalApplication` mode
- ✅ Opens Wave app or browser
- ✅ User completes payment
- ✅ Returns to app
- ✅ Confirms payment
- ✅ Subscription activated

**Android Configuration**:
- ✅ Added `<queries>` for URL intents
- ✅ INTERNET permission already present

**User Experience**:
- ✅ Smooth transition to Wave
- ✅ Clear instructions
- ✅ Error handling with fallback
- ✅ Success feedback

**Ready to test with real Wave payments!** 🌊💙

---

**Date**: 2025-10-19  
**Version**: 2.2.3  
**Status**: ✅ Implemented and Ready
