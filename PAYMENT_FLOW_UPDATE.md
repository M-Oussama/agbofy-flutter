# Payment Flow Update - Two-Step Process

## 🔄 New Flow: Shop Creation First, Payment Later

The onboarding flow has been updated to separate shop creation from payment processing.

---

## 📋 What Changed

### ❌ Old Flow (Single Step)
```
Complete Onboarding → Payment → Create Shop + Payment → Done
```

### ✅ New Flow (Two Steps)
```
Step 1: Complete Onboarding → Create Shop → Get Shop ID
Step 2: Select Payment → Attach Payment to Shop ID → Done
```

---

## 🎯 Implementation Changes

### 1. Validation Updated

**File**: `lib/core/services/OnboardingService.dart`

**Removed from validation:**
- ❌ `paymentMethod` - No longer required
- ❌ `hasCompletedPayment` - No longer required

**Still required:**
- ✅ Phone number
- ✅ Business info
- ✅ Shop details
- ✅ Products (at least 1)
- ✅ Plan selection

### 2. API Payload Updated

**File**: `lib/core/services/OnboardingService.dart` → `getOnboardingCompletionData()`

**Removed from payload:**
```dart
// NOT SENT ANYMORE:
// 'hasCompletedPayment': _data.hasCompletedPayment,
// 'paymentMethod': _data.paymentMethod,
```

**Current payload:**
```json
{
  "phoneNumber": "+228 57 58 75 75",
  "pinCode": "111111",
  "businessSector": "Technologie",
  "businessType": "Produits",
  "shopName": "My Shop",
  "shopAddress": "Lomé, Togo",
  "shopLatitude": 6.1256,
  "shopLongitude": 1.2223,
  "shopLogoUrl": "https://cloudinary.com/logo.jpg",
  "products": [...],
  "planName": "Basic",
  "planPrice": 5000.0,
  "currentStep": 20
}
```

### 3. Backend Creates (Step 1)

When calling `POST /onboarding/complete`:

✅ **Shop** - With unique domain  
✅ **Address** - With GPS coordinates  
✅ **Products** - All from array  
✅ **Categories** - Auto-created  
✅ **Subscription Plan** - Associated with shop  

❌ **Payment** - NOT created yet

### 4. Payment Handling (Step 2)

**After shop creation:**
1. Shop ID is returned in response
2. User navigates to payment selection
3. User selects payment method
4. Call separate payment API:
   ```
   POST /payment/attach
   {
     "shopId": "shop-uuid",
     "paymentMethod": "Mobile Money",
     "planName": "Basic",
     "planPrice": 5000.0
   }
   ```
5. Payment is linked to the shop

---

## 🔄 Updated Flow Diagram

```
┌─────────────────────────────────────────┐
│  Step 1: Shop Creation                  │
└─────────────────────────────────────────┘
                  ↓
    User completes onboarding
                  ↓
    Selects subscription plan
                  ↓
    Data Preview Screen
                  ↓
    Click "Tester l'API" or Continue
                  ↓
    POST /onboarding/complete
                  ↓
    ┌─────────────────────────┐
    │ Shop Created! ✅         │
    │ Shop ID: shop-uuid      │
    │ Domain: my-shop         │
    └─────────────────────────┘
                  ↓
┌─────────────────────────────────────────┐
│  Step 2: Payment Processing             │
└─────────────────────────────────────────┘
                  ↓
    Navigate to Payment Screen
                  ↓
    User selects payment method
                  ↓
    POST /payment/attach
    {
      "shopId": "shop-uuid",
      "paymentMethod": "Mobile Money",
      "planName": "Basic",
      "planPrice": 5000.0
    }
                  ↓
    ┌─────────────────────────┐
    │ Payment Attached! ✅     │
    │ Shop fully activated    │
    └─────────────────────────┘
                  ↓
    Navigate to Home/Dashboard
```

---

## 📝 Validation Changes

### Before (Required Payment)
```dart
// Old validation - REMOVED
if (_data.paymentMethod == null || _data.paymentMethod!.isEmpty) {
  errors.add('❌ Méthode de paiement non sélectionnée');
}
if (!_data.hasCompletedPayment) {
  errors.add('❌ Paiement non complété');
}
```

### After (Payment Not Required)
```dart
// New validation - REMOVED payment checks
// Payment is NOT required for shop creation
// It will be handled separately after shop is created
```

---

## 🎨 User Experience

### Step 1: Create Shop
1. ✅ Complete all onboarding steps
2. ✅ Add products
3. ✅ Select plan
4. ✅ Review data in preview
5. ✅ Click "Tester l'API" or continue
6. ✅ Shop created with ID and domain
7. ✅ See success message

### Step 2: Add Payment (Later)
1. 💳 Navigate to payment screen
2. 💳 Select payment method
3. 💳 Complete payment
4. 💳 Payment linked to shop
5. ✅ Shop fully activated

---

## 🔧 Technical Benefits

1. ✅ **Decoupled** - Shop creation independent of payment
2. ✅ **Flexible** - Users can create shop without immediate payment
3. ✅ **Testable** - Easy to test shop creation without payment
4. ✅ **Recoverable** - If payment fails, shop still exists
5. ✅ **Scalable** - Multiple payment methods can be added later

---

## 🧪 Testing

### Test Shop Creation (Without Payment)
```dart
// In Data Preview Screen
1. Fill all required fields
2. Click "Tester l'API"
3. Verify shop created
4. Check shop ID and domain returned
5. No payment required!
```

### Console Output
```
=== TESTING API CALL ===
Payload: {
  "phoneNumber": "+228...",
  "businessSector": "...",
  // NO payment fields
}

Response Status Code: 200
Response Data: {
  "id": "shop-uuid",
  "localDomain": "my-shop"
}

Succès! 🎉
Shop ID: shop-uuid
Domaine: my-shop
```

---

## 📚 Updated Documentation

All documentation has been updated to reflect the new flow:

- ✅ `ONBOARDING_API_INTEGRATION.md` - Updated payload examples
- ✅ `ONBOARDING_QUICKSTART_API.md` - Updated flow diagram
- ✅ `OnboardingService.dart` - Updated validation
- ✅ `DataPreviewScreen.dart` - Updated test button
- ✅ `PaymentConfirmationScreen.dart` - Updated validation

---

## 🚀 Next Steps

### For Backend Team
- [ ] Ensure `/onboarding/complete` doesn't require payment
- [ ] Create `/payment/attach` endpoint
- [ ] Accept shop ID for payment linking

### For Frontend Team
- [x] Remove payment validation from shop creation
- [x] Update API payload (no payment fields)
- [x] Update documentation
- [ ] Create payment screen (after shop creation)
- [ ] Implement payment API call

### For Testing
- [x] Test shop creation without payment
- [x] Verify shop ID returned
- [ ] Test payment attachment separately
- [ ] Verify end-to-end flow

---

## 💡 Summary

**Before**: Shop + Payment created together (single API call)  
**After**: Shop created first, Payment added later (two API calls)

**Benefits**:
- ✅ More flexible
- ✅ Easier to test
- ✅ Better error recovery
- ✅ Decoupled concerns

**User Impact**:
- ✅ Can create shop without immediate payment
- ✅ Can test shop creation easily
- ✅ Payment can be added anytime

---

**Date**: 2025-10-19  
**Version**: 2.1.0  
**Status**: ✅ Implemented and Documented
