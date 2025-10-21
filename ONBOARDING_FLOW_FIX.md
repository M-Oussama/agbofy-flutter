# Onboarding Flow Fix - First Time User

## Problem

When launching the app for the first time (no store configured), the app would:
1. Try to load shop configuration from API
2. Fail because no store exists yet
3. Show error message: "Il n'y a pas de boutique"
4. Never show the onboarding flow

## Solution

Modified the splash screen logic to check onboarding status **BEFORE** attempting to load shop configuration.

### New Flow Logic

```
App Launch
    ↓
Check Onboarding Status
    ↓
    ├─→ NOT Completed → Show Onboarding (Skip shop loading)
    │                    ↓
    │                    User completes onboarding
    │                    ↓
    │                    Creates shop via API
    │                    ↓
    │                    Restart app
    │                    ↓
    └─→ Completed → Load Shop Config → Show Home
```

### Code Changes

**File**: `lib/screens/splash_screen.dart`

#### Before:
```dart
@override
void initState() {
  super.initState();
  // Always tries to load shop config first
  BlocProvider.of<ShopConfigBloc>(context)
      .add(LoadShopConfigEvent(domainName));
}
```

#### After:
```dart
@override
void initState() {
  super.initState();
  _checkOnboardingAndLoadShop();
}

Future<void> _checkOnboardingAndLoadShop() async {
  // Check if onboarding is completed first
  final onboardingService = OnboardingService();
  final hasCompletedOnboarding = onboardingService.hasCompletedOnboarding();
  
  if (!hasCompletedOnboarding) {
    // Skip shop loading and go directly to onboarding
    await Future.delayed(const Duration(seconds: 1)); // Brief splash delay
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(
      RouterGenerator.onboardingWelcomeRoute
    );
  } else {
    // Load shop configuration only if onboarding is completed
    BlocProvider.of<ShopConfigBloc>(context)
        .add(LoadShopConfigEvent(domainName));
  }
}
```

## Benefits

1. ✅ **First-time users** see onboarding immediately (no error)
2. ✅ **Returning users** see their shop normally
3. ✅ **No API calls** until shop is created via onboarding
4. ✅ **Clean user experience** - no error messages on first launch

## Testing Scenarios

### Scenario 1: First Time User (No Onboarding Completed)
```
1. Install app
2. Launch app
3. ✅ See splash screen briefly
4. ✅ Navigate to onboarding welcome screen
5. Complete onboarding
6. Shop is created via API
7. Restart app
8. ✅ See splash → shop loads → home screen
```

### Scenario 2: Returning User (Onboarding Completed)
```
1. Launch app
2. ✅ See splash screen
3. ✅ Shop config loads from API
4. ✅ Navigate to home screen
```

### Scenario 3: Reset Onboarding (Testing)
```
1. Call OnboardingService().clearData()
2. Restart app
3. ✅ Onboarding shows again
4. ✅ No shop loading error
```

## How Onboarding Creates the Shop

When the user completes onboarding and payment:

1. **Data Collection**: All shop info collected during onboarding
2. **API Submission**: `PaymentConfirmationScreen` submits data to API
3. **Shop Creation**: Backend creates the shop with provided data
4. **Completion Flag**: `markOnboardingCompleted()` is called
5. **Next Launch**: App loads the newly created shop

### API Integration - IMPLEMENTED ✅

The onboarding completion now uses a **single API call** that creates everything at once:

**Endpoint**: `POST /onboarding/complete`

**What it creates**:
- ✅ Shop with unique domain
- ✅ Address with GPS coordinates
- ✅ All products
- ✅ All categories (auto-created)
- ✅ Subscription
- ✅ Payment record

**Implementation** in `PaymentConfirmationScreen._submitOnboardingData()`:

```dart
Future<void> _submitOnboardingData() async {
  try {
    // Validate data
    if (!_onboardingService.validateForSubmission()) {
      throw Exception('Données incomplètes');
    }

    // Get formatted data for API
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
    }
  } catch (e) {
    // Handle error with user feedback
  }
}
```

**See**: `ONBOARDING_API_INTEGRATION.md` for complete documentation.

## Data Flow

```
Onboarding Screens
    ↓
OnboardingService (Local Storage)
    ↓
Data Preview Screen (Review)
    ↓
Payment Screen
    ↓
Payment Confirmation Screen
    ↓
Submit to API → Create Shop
    ↓
Mark Onboarding Complete
    ↓
Navigate to Home
    ↓
Next Launch: Load Shop from API
```

## Important Notes

1. **No Shop = No Error**: First-time users won't see shop loading errors
2. **Onboarding Flag**: Stored in Hive (`onboarding_completed` key)
3. **Shop Creation**: Happens during onboarding completion via API
4. **Domain Name**: The `domainName` variable should be set based on user's shop after creation

## Files Modified

- ✅ `lib/screens/splash_screen.dart` - Added onboarding check before shop loading

## Related Documentation

- `ONBOARDING_README.md` - Complete onboarding documentation
- `ONBOARDING_TESTING.md` - Testing and reset instructions
- `ONBOARDING_UPDATES.md` - Recent updates (image picker, data preview)
