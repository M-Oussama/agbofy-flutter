# Onboarding API Integration

## Overview

The onboarding completion process uses a **single API call** that sends all collected data at once to create the shop, products, categories, address, and subscription in one request.

## API Endpoint

```
POST /onboarding/complete
```

## Implementation

### 1. API Provider Method

**File**: `lib/core/network_client/ApiProvider.dart`

```dart
Future<DataResponse> completeOnboarding(Map<String, dynamic> payload) async {
  try {
    Response response = await dio.post(
      "$BASE_URL/onboarding/complete",
      data: payload,
    );
    return DataResponse.fromJson(response.data);
  } catch (error, stacktrace) {
    return DataResponse.withError(error);
  }
}
```

### 2. Data Formatting

**File**: `lib/core/services/OnboardingService.dart`

The `getOnboardingCompletionData()` method formats all collected data into the structure expected by the backend:

```dart
Map<String, dynamic> getOnboardingCompletionData() {
  return {
    // User authentication
    'phoneNumber': _data.phoneNumber,
    'pinCode': _data.pinCode,
    
    // Business info
    'businessSector': _data.businessSector,
    'businessType': _data.businessType,
    
    // Shop info
    'shopName': _data.shopName,
    'shopAddress': _data.shopAddress,
    'shopLatitude': _data.shopLatitude,
    'shopLongitude': _data.shopLongitude,
    'shopLogoUrl': _data.shopLogoUrl,
    
    // Products array
    'products': _data.products.map((product) => {
      'productName': product.productName,
      'productPrice': product.productPrice,
      'productImageUrl': product.productImageUrl,
      'productCategories': product.productCategories,
    }).toList(),
    
    // Subscription
    'planName': _data.planName,
    'planPrice': _data.planPrice,
    'hasCompletedPayment': _data.hasCompletedPayment,
    'currentStep': _data.currentStep,
  };
}
```

### 3. API Call Integration

**File**: `lib/screens/onboarding/PaymentConfirmationScreen.dart`

The API call is made automatically when the payment confirmation screen loads:

```dart
Future<void> _submitOnboardingData() async {
  try {
    // Validate data
    if (!_onboardingService.validateForSubmission()) {
      throw Exception('Données incomplètes');
    }

    final payload = _onboardingService.getOnboardingCompletionData();

    // Submit to onboarding completion API
    final response = await _apiProvider.completeOnboarding(payload);

    if (response.statusCode == 200 && response.data != null) {
      // Extract shop information
      _shopId = response.data['id'];
      _shopDomain = response.data['localDomain'];
      
      // Mark complete
      await _onboardingService.setCurrentStep(22);
      setState(() => _isSubmitted = true);
    } else {
      throw Exception(response.statusMessage ?? 'Erreur lors de la création de la boutique');
    }
  } catch (e) {
    // Show error and allow retry
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Erreur: ${e.toString()}'),
        backgroundColor: Colors.red,
      ),
    );
  }
}
```

## Request Payload Example

**Note**: Payment is NOT included in shop creation. It will be handled separately.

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
    },
    {
      "productName": "Mouse",
      "productPrice": 15000.0,
      "productCategories": ["Accessoires"]
    }
  ],
  "planName": "Basic",
  "planPrice": 5000.0,
  "currentStep": 20
}
```

**Payment fields NOT included:**
- ❌ `hasCompletedPayment` - Not sent
- ❌ `paymentMethod` - Not sent

**Payment will be handled via a separate API after shop creation.**

## Response Format

### Success Response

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

### Error Response

```json
{
  "statusCode": 400,
  "statusMessage": "Error message",
  "data": null
}
```

## What Happens on the Backend

When you call `/onboarding/complete`, the backend automatically creates:

1. ✅ **Address** - Shop location with GPS coordinates
2. ✅ **Shop** - With unique domain (`localDomain`)
3. ✅ **Products** - All products from the array
4. ✅ **Categories** - Auto-created from product categories
5. ✅ **Subscription Plan** - Associated with the shop

**Payment is handled separately:**
- ❌ Payment NOT created during shop creation
- 💳 Use separate payment API after shop is created
- 🔗 Payment will be linked to shop ID

All in **ONE API call** for shop creation! Payment comes later.

## User Experience Flow

```
Payment Confirmation Screen Loads
    ↓
Validate Onboarding Data
    ↓
Format Data for API
    ↓
Call POST /onboarding/complete
    ↓
    ├─→ Success
    │   ├─→ Extract shop ID & domain
    │   ├─→ Show success message
    │   ├─→ Display shop domain
    │   └─→ Enable "Terminer" button
    │
    └─→ Error
        ├─→ Show error message
        └─→ Allow user to retry
```

## UI States

### 1. Loading State
- Shows loading spinner
- Message: "Création en cours..."
- Button disabled

### 2. Success State
- Shows success animation (Lottie)
- Message: "Félicitations ! 🎉"
- Displays shop domain in green card
- Shows summary and next steps
- Button enabled: "Terminer"

### 3. Error State
- Shows error in SnackBar
- Remains in loading state
- Automatically retries on screen reload

## Response Data Usage

The response contains important shop information:

```dart
// Extracted from response
_shopId = shopData['id'];           // Shop UUID
_shopDomain = shopData['localDomain'];  // e.g., "my-shop"
```

This data can be used to:
- Navigate to the shop dashboard
- Store the shop domain for future API calls
- Display confirmation to the user

## Error Handling

The implementation includes comprehensive error handling:

1. **Validation Errors**: Checked before API call
2. **Network Errors**: Caught and displayed to user
3. **API Errors**: Response status checked
4. **User Feedback**: Clear error messages in SnackBar

## Testing

### Test Successful Submission

1. Complete all onboarding steps
2. Add at least one product
3. Select a pricing plan
4. Complete payment
5. Verify API call is made
6. Check response data is displayed

### Test Error Handling

1. Disable network connection
2. Complete onboarding
3. Verify error message appears
4. Re-enable network
5. Reload screen to retry

### Verify Data Format

Use the Data Preview Screen to:
- View formatted JSON
- Copy payload to clipboard
- Verify all required fields are present

## Integration Checklist

- ✅ API method added to `ApiProvider`
- ✅ Data formatting method in `OnboardingService`
- ✅ API call integrated in `PaymentConfirmationScreen`
- ✅ Response handling implemented
- ✅ Shop domain display added
- ✅ Error handling with user feedback
- ✅ Loading and success states
- ✅ Documentation complete

## Related Files

- `lib/core/network_client/ApiProvider.dart` - API methods
- `lib/core/services/OnboardingService.dart` - Data management
- `lib/screens/onboarding/PaymentConfirmationScreen.dart` - API integration
- `lib/screens/onboarding/DataPreviewScreen.dart` - Data preview
- `lib/models/onboarding/OnboardingData.dart` - Data models

## Notes

- The API call uses `withoutAuth: true` since the user hasn't logged in yet
- All product images and shop logos should be uploaded to Cloudinary first
- The `shopLogoUrl` and `productImageUrl` should contain the full Cloudinary URLs
- Categories are automatically created from the `productCategories` array
- The shop is created with `active: false` by default
