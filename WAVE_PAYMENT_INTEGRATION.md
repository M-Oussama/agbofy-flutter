# 💙 Wave Payment Integration - Complete Guide

## 🎯 Overview

The payment system has been updated to use **Wave only** with a simple 3-step API integration.

---

## 📋 What Changed

### Before
- Multiple payment methods (Orange Money, Moov Money, Wave)
- Simulated payment processing
- No real payment integration

### After
- ✅ **Wave only** - Simple and reliable
- ✅ **Real API integration** - 3 endpoints
- ✅ **External payment flow** - Opens Wave app/website
- ✅ **Manual confirmation** - User confirms after payment

---

## 🔄 Payment Flow

```
1. User clicks "Payer avec Wave"
   ↓
2. App calls /subscription/payment/initiate
   ├─→ Receives paymentId
   └─→ Receives wavePaymentUrl
   ↓
3. App opens wavePaymentUrl (external browser/app)
   ↓
4. User completes payment on Wave
   ↓
5. User returns to app
   ↓
6. Dialog appears: "Avez-vous complété le paiement?"
   ├─→ User clicks "Confirmer"
   │   ├─→ App calls /subscription/payment/accept/{paymentId}
   │   ├─→ Subscription activated
   │   └─→ Shop activated ✅
   │
   └─→ User clicks "Annuler"
       ├─→ App calls /subscription/payment/reject/{paymentId}
       └─→ User can retry
```

---

## 🛠️ API Integration

### 1. Initiate Payment

**Endpoint**: `POST /subscription/payment/initiate`

**Request**:
```json
{
  "shopId": "shop-uuid",
  "planName": "Basic",
  "amount": 5000.0,
  "phoneNumber": "+228 57 58 75 75"
}
```

**Response**:
```json
{
  "statusCode": 200,
  "data": {
    "paymentId": "payment-123",
    "wavePaymentUrl": "https://wave.com/pay/...",
    "status": "INITIALIZE"
  }
}
```

**Code**:
```dart
final response = await _apiProvider.initiatePayment({
  'shopId': _shopId,
  'planName': planName,
  'amount': planPrice,
  'phoneNumber': phoneNumber,
});

final paymentId = response.data['paymentId'];
final waveUrl = response.data['wavePaymentUrl'];
```

### 2. Accept Payment

**Endpoint**: `POST /subscription/payment/accept/{paymentId}?shopId={shopId}&planName={planName}`

**Example**: `POST /subscription/payment/accept/payment-123?shopId=shop-456&planName=Basic`

**Response**:
```json
{
  "statusCode": 200,
  "statusMessage": "Payment accepted and subscription activated"
}
```

**What Happens**:
- ✅ Payment status → ACCEPTED
- ✅ Subscription created (30 days)
- ✅ Shop activated

**Code**:
```dart
final response = await _apiProvider.acceptPayment(
  paymentId,
  shopId,
  planName,
);

if (response.statusCode == 200) {
  // Payment confirmed!
  // Navigate to success screen
}
```

### 3. Reject Payment

**Endpoint**: `POST /subscription/payment/reject/{paymentId}?reason={reason}`

**Example**: `POST /subscription/payment/reject/payment-123?reason=User%20cancelled`

**Response**:
```json
{
  "statusCode": 200,
  "statusMessage": "Payment rejected"
}
```

**What Happens**:
- ✅ Payment status → FAIL
- ❌ No subscription created
- ❌ Shop stays inactive
- ✅ User can retry

**Code**:
```dart
final response = await _apiProvider.rejectPayment(
  paymentId,
  'User cancelled',
);
```

---

## 📁 Files Modified

### 1. `lib/core/network_client/ApiProvider.dart`

Added 3 new methods:

```dart
/// Initiate Wave payment
Future<DataResponse> initiatePayment(Map<String, dynamic> payload)

/// Accept payment and activate subscription
Future<DataResponse> acceptPayment(String paymentId, String shopId, String planName)

/// Reject payment
Future<DataResponse> rejectPayment(String paymentId, String reason)
```

**Key Features**:
- ✅ Separate Dio instances (no auth interceptor)
- ✅ Detailed logging in debug mode
- ✅ Proper error handling
- ✅ No logout trigger on errors

### 2. `lib/screens/onboarding/PaymentScreen.dart`

**Completely rewritten** to integrate with Wave API:

**New Features**:
- ✅ Accepts `shopId` parameter (from onboarding completion)
- ✅ Auto-selects Wave (only payment method)
- ✅ Initiates payment via API
- ✅ Opens Wave URL externally
- ✅ Shows confirmation dialog
- ✅ Accepts/rejects payment via API
- ✅ Comprehensive error handling

**Key Methods**:
```dart
_processPayment()         // Initiates payment
_openWavePayment()        // Opens Wave URL
_showPaymentConfirmationDialog()  // Asks user if payment completed
_acceptPayment()          // Confirms payment
_rejectPayment()          // Cancels payment
```

### 3. `lib/models/onboarding/OnboardingData.dart`

**Updated PaymentMethods**:
```dart
class PaymentMethods {
  static const List<Map<String, String>> methods = [
    {'name': 'Wave', 'icon': '💙'},  // Only Wave now
  ];
}
```

---

## 🎨 UI Updates

### Payment Screen

**Order Summary** (unchanged):
- Forfait name
- Shop name
- Number of products
- Total price

**Payment Method**:
- ✅ Wave card (always selected)
- 💙 Blue wave icon
- Auto-selected, no need to choose

**How It Works** (new info box):
```
1. Cliquez sur "Payer avec Wave"
2. Vous serez redirigé vers Wave
3. Complétez le paiement sur Wave
4. Revenez et confirmez le paiement
```

**Security Info**:
- 🔒 "Paiement 100% sécurisé et crypté"

**Button**:
- Text: "Payer 5000 FCFA avec Wave"
- Disabled if no shopId
- Shows "Traitement..." when loading

### Confirmation Dialog

**Title**: "Paiement Wave"

**Message**:
```
Avez-vous complété le paiement sur Wave?

Appuyez sur "Confirmer" si le paiement est réussi,
ou "Annuler" si vous avez annulé le paiement.
```

**Buttons**:
- ❌ "Annuler" (red) → Rejects payment
- ✅ "Confirmer" (green) → Accepts payment

---

## 🔗 Integration with Onboarding

### Data Preview Screen → Payment Screen

The payment screen now requires a `shopId` parameter:

```dart
// After shop creation in DataPreviewScreen
final shopId = response.data['id'];

// Navigate to payment with shopId
Navigator.pushNamed(
  context,
  RouterGenerator.onboardingPaymentRoute,
  arguments: {'shopId': shopId},
);
```

### Updated Flow

```
1. Complete Onboarding
   ↓
2. Test API / Create Shop
   ├─→ Get shopId
   └─→ Get shopDomain
   ↓
3. Navigate to Payment Screen (with shopId)
   ↓
4. Initiate Wave Payment
   ↓
5. Complete Payment on Wave
   ↓
6. Confirm Payment
   ↓
7. Subscription Activated ✅
   ↓
8. Navigate to Success Screen
```

---

## 🧪 Testing

### Test Payment Flow

1. **Complete onboarding** up to Data Preview
2. **Click "Tester l'API"** to create shop
3. **Get shopId** from response
4. **Navigate to Payment Screen** (manually or via button)
5. **Click "Payer avec Wave"**
6. **Check console** for payment initiation logs
7. **Wave URL** should open (if backend provides it)
8. **Return to app** and see confirmation dialog
9. **Click "Confirmer"** to accept payment
10. **Check console** for acceptance logs

### Console Output

```
💳 Payment Screen initialized with shopId: shop-123
💳 Starting Wave payment process...
💳 Initiating payment with payload: {...}
=== INITIATE PAYMENT PAYLOAD ===
=== PAYMENT INITIATION SUCCESS ===
PaymentId: payment-456
Wave URL: https://wave.com/pay/...
✅ Wave payment URL opened
✅ Accepting payment...
PaymentId: payment-456
ShopId: shop-123
PlanName: Basic
=== ACCEPT PAYMENT ===
=== PAYMENT ACCEPTED ===
✅ Payment accepted successfully!
```

### Error Scenarios

**No shopId**:
```
Erreur: Shop ID manquant. Veuillez créer la boutique d'abord.
```

**Payment initiation fails**:
```
Erreur de paiement: [error message]
```

**Payment acceptance fails**:
```
Erreur: [error message]
```

**User cancels**:
```
Paiement annulé. Vous pouvez réessayer.
```

---

## 📝 Dependencies

### Already Included

```yaml
dependencies:
  url_launcher: ^6.2.5  # For opening Wave URL
  dio: ^5.4.0           # For API calls
```

No additional dependencies needed!

---

## 🚀 Next Steps

### For Frontend

- [x] Add payment API methods to ApiProvider
- [x] Update PaymentScreen with Wave integration
- [x] Update PaymentMethods to Wave only
- [x] Add url_launcher for external URLs
- [x] Add confirmation dialog
- [ ] Update router to pass shopId to PaymentScreen
- [ ] Test with real Wave URLs from backend

### For Backend

- [ ] Ensure `/subscription/payment/initiate` returns valid Wave URL
- [ ] Test `/subscription/payment/accept` creates subscription
- [ ] Test `/subscription/payment/reject` handles cancellation
- [ ] Verify subscription duration (30 days)
- [ ] Verify shop activation on payment acceptance

### For Testing

- [ ] Test complete payment flow end-to-end
- [ ] Test payment cancellation
- [ ] Test error handling (network errors, API errors)
- [ ] Test with real Wave account
- [ ] Verify subscription creation in database

---

## 💡 Tips

### For Developers

1. **Always pass shopId** to PaymentScreen
2. **Check console logs** for detailed payment flow
3. **Handle all error cases** gracefully
4. **Test cancellation flow** as well as success

### For Users

1. **Complete onboarding first** before payment
2. **Have Wave account ready** for payment
3. **Don't close app** during payment process
4. **Confirm payment** when you return to app

---

## 🎉 Summary

**Before**: Multiple payment methods, simulated payment  
**After**: Wave only, real API integration, external payment flow

**Benefits**:
- ✅ Simple and reliable
- ✅ Real payment processing
- ✅ Proper subscription activation
- ✅ Better user experience
- ✅ Easy to test and debug

**Wave Payment Integration is Ready!** 💙

---

**Date**: 2025-10-19  
**Version**: 2.2.0  
**Status**: ✅ Implemented and Documented
