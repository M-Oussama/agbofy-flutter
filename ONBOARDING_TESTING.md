# Onboarding Testing Guide

## How Onboarding Works

The onboarding flow is designed to show **only once** when a user first opens the app. After completion, the user will always go directly to the home screen.

### Flow Logic

1. **First Launch**: User sees the onboarding welcome screen
2. **During Onboarding**: Progress is automatically saved after each step
3. **After Completion**: User goes directly to home screen on subsequent launches
4. **Persistent Storage**: Onboarding completion status is stored in Hive local database

## Testing the Onboarding

### Method 1: Fresh Install (Recommended)
1. Uninstall the app completely
2. Reinstall and run
3. Onboarding will show automatically

### Method 2: Clear App Data (Android)
1. Go to Settings → Apps → Agbofy
2. Clear Storage/Data
3. Relaunch the app

### Method 3: Clear App Data (iOS)
1. Uninstall the app
2. Reinstall
3. Relaunch the app

### Method 4: Programmatic Reset (For Development)

Add this temporary code to test onboarding reset:

```dart
// In any screen (e.g., ProfileScreen or SettingsScreen)
import '../../core/services/OnboardingService.dart';

// Add a button or menu option
ElevatedButton(
  onPressed: () async {
    // Clear onboarding data and completion flag
    await OnboardingService().clearData();
    
    // Restart the app or navigate to splash
    Navigator.pushNamedAndRemoveUntil(
      context,
      RouterGenerator.splashRoute,
      (route) => false,
    );
  },
  child: Text('Reset Onboarding (Dev Only)'),
)
```

## Onboarding Completion Check

The app checks onboarding status in `SplashScreen`:

```dart
onDoneLoading() async {
  final onboardingService = OnboardingService();
  final hasCompletedOnboarding = onboardingService.hasCompletedOnboarding();
  
  if (!hasCompletedOnboarding) {
    // Show onboarding
    Navigator.pushReplacementNamed(context, RouterGenerator.onboardingWelcomeRoute);
  } else {
    // Go to home
    Navigator.pushReplacementNamed(context, RouterGenerator.homeRoute);
  }
}
```

## Key Methods in OnboardingService

### Check if Onboarding is Completed
```dart
bool hasCompletedOnboarding = OnboardingService().hasCompletedOnboarding();
```

### Mark Onboarding as Completed
```dart
await OnboardingService().markOnboardingCompleted();
```
This is automatically called in `PaymentConfirmationScreen` when the user finishes.

### Clear Onboarding Data (Reset)
```dart
await OnboardingService().clearData();
```
This clears all onboarding data AND the completion flag, allowing onboarding to show again.

## Troubleshooting

### Onboarding Not Showing
- Check if `OnboardingService().init()` is called in `main.dart`
- Verify Hive is properly initialized
- Check if completion flag is set: `OnboardingService().hasCompletedOnboarding()`

### Onboarding Shows Every Time
- The completion flag might not be saving properly
- Check Hive permissions and storage
- Verify `markOnboardingCompleted()` is called in `PaymentConfirmationScreen`

### Can't Skip Onboarding
- This is by design - onboarding must be completed once
- For testing, use the reset methods above

## Production Considerations

1. **Remove Dev Reset Buttons**: Before production, remove any UI that allows users to reset onboarding
2. **Analytics**: Consider adding analytics to track onboarding completion rates
3. **Error Handling**: Ensure proper error handling if Hive storage fails
4. **Migration**: If you update onboarding flow, consider version checking

## Data Persistence

Onboarding data is stored in Hive with these keys:
- `onboarding_data`: The actual onboarding form data
- `onboarding_completed`: Boolean flag indicating completion

Location: Device local storage (platform-specific)
- Android: `/data/data/com.yourapp/app_flutter/`
- iOS: `Library/Application Support/`
