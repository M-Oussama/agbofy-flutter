import 'dart:async';
import 'package:flutter/material.dart';
import 'package:app_links/app_links.dart';
import '../NavigationService.dart';
import '../RouterGenerator.dart';
import '../locator.dart';
import '../network_client/ApiProvider.dart';
import 'OnboardingService.dart';

/// Service to handle deep links for payment success/error callbacks
class DeepLinkService {
  static final DeepLinkService _instance = DeepLinkService._internal();
  factory DeepLinkService() => _instance;
  DeepLinkService._internal();

  late AppLinks _appLinks;
  StreamSubscription? _linkSubscription;
  final _onboardingService = OnboardingService();
  final _apiProvider = ApiProvider(withoutAuth: true);
  
  // Lazy getter for navigation service (to avoid initialization order issues)
  NavigationService get _navigationService => locator<NavigationService>();
  
  // Store current payment context
  String? _currentShopId;
  String? _currentPlanName;

  /// Set current payment context
  void setPaymentContext(String shopId, String planName) {
    _currentShopId = shopId;
    _currentPlanName = planName;
    print('🔗 Payment context set: shopId=$shopId, planName=$planName');
  }

  /// Initialize deep link handling
  Future<void> init() async {
    try {
      _appLinks = AppLinks();

      // Handle deep links (both initial and runtime)
      _linkSubscription = _appLinks.uriLinkStream.listen(
        (Uri uri) {
          print('🔗 Received deep link: $uri');
          _handleDeepLink(uri.toString());
        },
        onError: (err) {
          print('❌ Deep link error: $err');
        },
      );
      
      print('🔗 DeepLinkService initialized successfully');
    } catch (e) {
      print('❌ Error initializing deep link service: $e');
    }
  }

  /// Handle incoming deep link
  Future<void> _handleDeepLink(String link) async {
    try {
      final uri = Uri.parse(link);
      print('🔗 Parsing deep link: ${uri.toString()}');
      print('🔗 Host: ${uri.host}, Port: ${uri.port}, Path: ${uri.path}');

      // Check if this is a payment callback URL
      if (uri.host == 'api.agbofy.com' ||
          (uri.host == '192.168.1.65' && uri.port == 8090)) {
        await _handlePaymentCallback(uri);
      } else {
        print('⚠️ Unhandled deep link: $link');
      }
    } catch (e) {
      print('❌ Error handling deep link: $e');
    }
  }

  /// Handle payment success/error callback
  /// Any callback from the ngrok domain means payment was successful
  Future<void> _handlePaymentCallback(Uri uri) async {
    try {
      final path = uri.path;
      final queryParams = uri.queryParameters;
      print('💳 Processing payment callback: $path');
      print('💳 Query parameters: $queryParams');
      
      // If the app receives ANY callback from the payment domain, it means success
      // The backend only redirects back to the app when payment is successful
      print('✅ Payment callback received - treating as SUCCESS');
      
      // Try to extract payment ID from various sources
      String? paymentId = queryParams['paymentId'] ?? 
                         queryParams['id'] ?? 
                         queryParams['payment_id'];
      
      // If no payment ID in query params, try to extract from path
      if (paymentId == null || paymentId.isEmpty) {
        // Check if path contains an ID pattern
        final pathSegments = path.split('/').where((s) => s.isNotEmpty).toList();
        if (pathSegments.isNotEmpty) {
          // Use the last segment as potential payment ID
          final lastSegment = pathSegments.last;
          if (lastSegment.isNotEmpty && lastSegment != '.well-known' && lastSegment != 'assetlinks.json') {
            paymentId = lastSegment;
            print('💳 Payment ID extracted from path: $paymentId');
          }
        }
      }

      if (paymentId == null || paymentId.isEmpty) {
        print('⚠️ No payment ID found in URL');
        print('✅ Processing payment SUCCESS without ID (using stored context)');
        // We can still process if we have the context stored
        if (_currentShopId != null && _currentPlanName != null) {
          await _processPaymentResult('', true); // Always success
        } else {
          print('❌ No payment context available');
        }
        return;
      }

      print('💳 Payment ID: $paymentId');
      // Handle payment result - always success
      await _processPaymentResult(paymentId, true);
    } catch (e) {
      print('❌ Error handling payment callback: $e');
    }
  }

  /// Process payment result and update app state
  Future<void> _processPaymentResult(String paymentId, bool isSuccess) async {
    try {
      print('✅ Payment callback received - Payment ID: $paymentId');
      
      // Check if onboarding data is valid
      print('🔍 Checking onboarding data...');
      final validationErrors = _onboardingService.getValidationErrors();
      if (validationErrors.isNotEmpty) {
        print('⚠️ Validation errors found:');
        for (var error in validationErrors) {
          print(error);
        }
        print('⚠️ Please complete all onboarding steps before payment');
        
        _showSnackBar(
          '⚠️ Veuillez compléter toutes les étapes avant le paiement',
          Colors.orange,
        );
        return;
      }
      
      // Skip API call - just mark onboarding as complete and navigate
      print('💾 Saving payment information...');
      await _onboardingService.setPaymentMethod('Wave');
      await _onboardingService.setPaymentCompleted(true);
      await _onboardingService.setCurrentStep(22); // Final step
      
      print('💾 Marking onboarding as completed...');
      await _onboardingService.markOnboardingCompleted();
      
      print('✅ Onboarding marked as completed');
      print('🔍 Verifying completion status: ${_onboardingService.hasCompletedOnboarding()}');
      
      // Longer delay to ensure Hive has written to disk
      await Future.delayed(const Duration(milliseconds: 1000));
      
      // Verify one more time before navigation
      final finalCheck = _onboardingService.hasCompletedOnboarding();
      print('🔍 Final verification before navigation: $finalCheck');
      
      if (!finalCheck) {
        print('❌ CRITICAL: Completion flag is FALSE after saving!');
        print('❌ This indicates a Hive persistence issue');
      }
      
      // Navigate to splash screen which will load shop data and then go to home
      print('🚀 Navigating to splash screen to load shop data...');
      final navigated = _navigationService.navigatorKey.currentState?.pushNamedAndRemoveUntil(
        RouterGenerator.splashRoute,
        (route) => false, // Remove all previous routes
      );
      
      if (navigated != null) {
        print('✅ Navigation to splash screen initiated');
      } else {
        print('❌ Navigation failed - navigator key might be null');
      }
      
      // Show success message
      _showSnackBar(
        '✅ Paiement réussi! Bienvenue dans votre boutique.',
        Colors.green,
      );
    } catch (e) {
      print('❌ Error processing payment result: $e');
      
      // Show generic error
      _showSnackBar(
        '❌ Erreur lors du traitement du paiement: $e',
        Colors.red,
      );
    }
  }

  /// Show snackbar message
  void _showSnackBar(String message, Color backgroundColor) {
    final context = _navigationService.navigatorKey.currentContext;
    if (context != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: backgroundColor,
          duration: const Duration(seconds: 4),
        ),
      );
    }
  }

  /// Dispose resources
  void dispose() {
    _linkSubscription?.cancel();
  }
}
