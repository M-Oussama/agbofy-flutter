# Onboarding API - Quick Start Guide

## 🚀 Single API Call Implementation

The onboarding completion is now fully integrated with a **single API endpoint** that creates everything at once.

## 📍 Endpoint

```
POST /onboarding/complete
```

## ✅ What Gets Created

When you call this endpoint, the backend automatically creates:

1. **Shop** - With unique domain (`localDomain`)
2. **Address** - With GPS coordinates
3. **Products** - All products from array
4. **Categories** - Auto-created from product categories
5. **Subscription Plan** - Based on selected plan

**⚠️ Payment is NOT created:**
- Payment will be handled via a separate API
- Shop is created first, payment comes later
- Use returned shop ID for payment API

## 📦 Request Format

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
  "products": [
    {
      "productName": "Laptop",
      "productPrice": 450000.0,
      "productImageUrl": "https://cloudinary.com/product.jpg",
      "productCategories": ["Électronique"]
    }
  ],
  "planName": "Basic",
  "planPrice": 5000.0,
  "currentStep": 20
}
```

**Note**: `hasCompletedPayment` and `paymentMethod` are NOT included. Payment is handled separately.

## 📥 Response Format

```json
{
  "statusCode": 200,
  "statusMessage": "Onboarding completed successfully",
  "data": {
    "id": "shop-uuid",
    "localDomain": "my-shop",
    "name": {"fr": "My Shop"},
    "active": false
  }
}
```

## 💻 Flutter Implementation

### 1. API Method (Already Added)

```dart
// lib/core/network_client/ApiProvider.dart
final response = await _apiProvider.completeOnboarding(payload);
```

### 2. Get Formatted Data

```dart
// lib/core/services/OnboardingService.dart
final payload = _onboardingService.getOnboardingCompletionData();
```

### 3. Call API

```dart
// lib/screens/onboarding/PaymentConfirmationScreen.dart
final response = await _apiProvider.completeOnboarding(payload);

if (response.statusCode == 200 && response.data != null) {
  final shopId = response.data['id'];
  final shopDomain = response.data['localDomain'];
  // Success!
}
```

## 🔄 Flow Diagram

```
User Selects Plan
    ↓
Data Preview Screen (Test Button Available)
    ↓
Validate Data
    ↓
Format Payload (getOnboardingCompletionData)
    ↓
POST /onboarding/complete
    ↓
    ├─→ Success (200)
    │   ├─→ Extract shop ID & domain
    │   ├─→ Save shop ID for payment
    │   ├─→ Show success animation
    │   ├─→ Display shop domain
    │   └─→ Navigate to payment selection
    │
    └─→ Error (4xx/5xx)
        ├─→ Show error message
        └─→ Allow retry

After Shop Creation:
    ↓
User Selects Payment Method
    ↓
POST /payment/attach (separate API)
    ↓
Link payment to shop ID
```

## 🎨 UI States

### Loading
- Spinner animation
- "Création en cours..."
- Button disabled

### Success
- ✅ Success animation (Lottie)
- 🎉 "Félicitations !"
- 🏪 Shop domain displayed
- ✅ "Terminer" button enabled

### Error
- ❌ Error SnackBar
- 🔄 Retry available

## 🧪 Testing

### 🚀 Quick Test (NEW!)

**Use the Test Button in Data Preview Screen:**

1. Complete onboarding up to Data Preview Screen
2. Click **"Tester l'API"** button (orange section)
3. Watch the API call in real-time
4. See result: Success ✅ or Error ❌
5. No need to redo onboarding each time!

**Benefits:**
- ✅ Test API without completing payment
- ✅ See response immediately
- ✅ Retry instantly
- ✅ View shop ID and domain
- ✅ Console logs for debugging

### Test Data Preview

1. Navigate to Data Preview Screen (before payment)
2. Toggle to "JSON Brut" view
3. Copy the JSON payload
4. Verify all fields are present

### Test Full Flow

1. Complete onboarding flow
2. Add products with images
3. Select pricing plan
4. Complete payment
5. Watch console for API payload
6. Verify success response

### Test Error Handling

1. Disable network
2. Complete onboarding
3. Verify error message
4. Re-enable network
5. Reload screen

## 📝 Required Fields

### Minimum Required
- ✅ `phoneNumber`
- ✅ `businessSector`
- ✅ `businessType`
- ✅ `shopName`
- ✅ `shopAddress`
- ✅ `products` (at least 1)
- ✅ `planName`

### Optional Fields
- `pinCode` (recommended for security)
- `shopLatitude` / `shopLongitude` (for GPS)
- `shopLogoUrl` (if user uploaded logo)
- `productImageUrl` (if product has image)

### NOT Required (Handled Separately)
- ❌ `hasCompletedPayment` - Not sent
- ❌ `paymentMethod` - Not sent
- 💳 Payment handled via separate API after shop creation

## 🔐 Authentication

The API call uses `withoutAuth: true` because:
- User hasn't logged in yet
- This is the registration/onboarding endpoint
- JWT token will be provided after shop creation

## 📸 Image Upload Flow

```
1. User selects image (shop logo or product)
    ↓
2. Upload to Cloudinary
    ↓
3. Get Cloudinary URL
    ↓
4. Store URL in OnboardingService
    ↓
5. Include URL in API payload
```

## 🐛 Common Issues

### Issue: "Données incomplètes"
**Solution**: Ensure all required fields are filled
- Check `validateForSubmission()` returns true
- Use Data Preview Screen to verify

### Issue: Network Error
**Solution**: Check internet connection
- Verify BASE_URL is correct
- Check device/emulator network

### Issue: 401/403 Error
**Solution**: Verify authentication
- Ensure `withoutAuth: true` is set
- Check API endpoint is public

### Issue: Products Not Created
**Solution**: Verify product format
- Each product needs `productName`, `productPrice`
- `productCategories` must be non-empty array

## 📚 Related Documentation

- **`ONBOARDING_API_INTEGRATION.md`** - Complete API documentation
- **`ONBOARDING_FLOW_FIX.md`** - Onboarding flow overview
- **`ONBOARDING_README.md`** - Complete onboarding guide
- **`ONBOARDING_TESTING.md`** - Testing instructions

## 🎯 Key Files

```
lib/
├── core/
│   ├── network_client/
│   │   └── ApiProvider.dart          # API methods
│   └── services/
│       └── OnboardingService.dart    # Data formatting
├── screens/
│   └── onboarding/
│       ├── PaymentConfirmationScreen.dart  # API integration
│       └── DataPreviewScreen.dart          # Data preview
└── models/
    └── onboarding/
        └── OnboardingData.dart       # Data models
```

## ✨ Benefits

1. **Single Request** - No multiple API calls needed
2. **Atomic Operation** - All or nothing (transaction)
3. **Simplified Flow** - One endpoint to manage
4. **Better UX** - Faster shop creation
5. **Error Handling** - Centralized error management

## 🚦 Next Steps After Success

1. User clicks "Terminer"
2. `markOnboardingCompleted()` called
3. Navigate to home screen
4. Next app launch loads shop from API
5. User can start managing their shop

---

**Need help?** See `ONBOARDING_API_INTEGRATION.md` for detailed documentation.
