# Debug: Onboarding Still Going Back to Start

## Changes Made to Fix the Issue

### 1. **Added Hive Flush**
```dart
// OnboardingService.dart - markOnboardingCompleted()
await _box?.put(_completedKey, true);
await _box?.flush(); // Force write to disk immediately
```

### 2. **Added Verification**
```dart
// Verify the flag was actually saved
final isCompleted = _box?.get(_completedKey, defaultValue: false) ?? false;
print('✅ Onboarding completion flag saved: $isCompleted');
```

### 3. **Increased Delay**
```dart
// DeepLinkService.dart
await Future.delayed(const Duration(milliseconds: 1000)); // Increased from 500ms
```

### 4. **Added Comprehensive Logging**
Now you'll see detailed logs showing:
- When onboarding is being marked complete
- Whether the flag was saved successfully
- What the SplashScreen sees when checking completion status

## How to Test

### **Step 1: Clear App Data**
Before testing, completely clear the app data:
```bash
# Uninstall the app
adb uninstall com.agbofy.app

# Or clear app data
adb shell pm clear com.agbofy.app
```

### **Step 2: Run the App and Watch Logs**
```bash
flutter run -d M2102J20SG
```

### **Step 3: Complete Onboarding**
Go through the entire onboarding flow until payment.

### **Step 4: Trigger Payment Success**
When you reach the payment screen, manually navigate to:
```
http://api.agbofy.com/unique-id-success-{paymentId}
```

### **Step 5: Watch for These Logs**

**Expected logs after payment success:**
```
✅ Payment accepted successfully via API
💾 Saving payment information...
💾 Marking onboarding as completed...
🔄 Marking onboarding as completed...
✅ Onboarding completion flag saved: true
✅ Onboarding marked as completed
🔍 Verifying completion status: true
```

**If you see this, it's BAD:**
```
❌ WARNING: Completion flag was not saved properly!
```

### **Step 6: Close and Reopen App**
After successful payment:
1. Close the app completely (swipe away from recent apps)
2. Reopen the app
3. Watch for these logs:

**Expected (GOOD):**
```
🔍 SplashScreen: Checking onboarding status...
📊 Has completed onboarding: true
➡️ Loading shop configuration for home screen
```

**If you see this (BAD):**
```
🔍 SplashScreen: Checking onboarding status...
📊 Has completed onboarding: false
➡️ Navigating to onboarding welcome screen
```

## Possible Issues and Solutions

### **Issue 1: Hive Box Not Initialized**
**Symptom:** Logs show `_box` is null

**Solution:** Check that `OnboardingService().init()` is called in `main.dart`:
```dart
Future start() async {
  await AppInit.init();
  await PushNotificationsManager().init();
  await OnboardingService().init(); // Must be here
}
```

### **Issue 2: Multiple OnboardingService Instances**
**Symptom:** Flag is saved but not read correctly

**Solution:** OnboardingService is a singleton, but verify you're not creating new instances. Always use:
```dart
final _onboardingService = OnboardingService(); // Gets singleton
```

### **Issue 3: Hive Box Name Mismatch**
**Symptom:** Data saved but not found on restart

**Check:** Verify box name is consistent:
```dart
static const String _boxName = 'onboarding_box';
static const String _completedKey = 'onboarding_completed';
```

### **Issue 4: App Killed Before Flush**
**Symptom:** Works in debug but not in release

**Solution:** The 1000ms delay should help, but if app is killed immediately after navigation, data might not persist. Consider:
```dart
// Wait for flush before navigating
await _box?.flush();
await Future.delayed(const Duration(milliseconds: 1000));
// Then navigate
```

## Manual Verification

You can manually check if the flag is saved using ADB:

```bash
# Find the app's data directory
adb shell run-as com.agbofy.app ls -la /data/data/com.agbofy.app/app_flutter/

# Look for hive files
adb shell run-as com.agbofy.app ls -la /data/data/com.agbofy.app/app_flutter/onboarding_box*
```

## Alternative Approach: SharedPreferences

If Hive continues to have issues, we can use SharedPreferences as a backup:

```dart
import 'package:shared_preferences/shared_preferences.dart';

Future<void> markOnboardingCompleted() async {
  // Hive
  await _box?.put(_completedKey, true);
  await _box?.flush();
  
  // Backup with SharedPreferences
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('onboarding_completed', true);
  
  // Update data
  _data.hasCompletedPayment = true;
  _data.currentStep = totalSteps;
  await _saveData();
}

bool hasCompletedOnboarding() {
  // Try Hive first
  final hiveCompleted = _box?.get(_completedKey, defaultValue: false) ?? false;
  if (hiveCompleted) return true;
  
  // Fallback to SharedPreferences (synchronous read)
  // Note: This requires async initialization
  return false;
}
```

## Next Steps

1. **Run the app with logging enabled**
2. **Complete the payment flow**
3. **Check the logs for the expected output**
4. **Share the logs if issue persists**

The logs will tell us exactly where the problem is:
- Is the flag being saved? (Check for "✅ Onboarding completion flag saved: true")
- Is the flag being read? (Check SplashScreen logs)
- Is there a timing issue? (Check if navigation happens before flush)

## Emergency Workaround

If the issue persists, you can temporarily bypass onboarding check:

```dart
// In splash_screen.dart (TEMPORARY ONLY)
Future<void> _checkOnboardingAndLoadShop() async {
  final onboardingService = OnboardingService();
  final hasCompletedOnboarding = true; // Force true for testing
  
  // ... rest of code
}
```

This will help determine if the issue is with:
- The saving mechanism (Hive)
- The reading mechanism (SplashScreen)
- The navigation flow
