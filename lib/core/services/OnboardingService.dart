import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import '../../models/onboarding/OnboardingData.dart';

/// Singleton service for managing onboarding state and persistence
class OnboardingService {
  static final OnboardingService _instance = OnboardingService._internal();
  factory OnboardingService() => _instance;
  OnboardingService._internal();

  static const String _boxName = 'onboarding_box';
  static const String _dataKey = 'onboarding_data';
  static const String _completedKey = 'onboarding_completed';

  Box? _box;
  OnboardingData _data = OnboardingData();

  /// Get current onboarding data
  OnboardingData get data => _data;

  /// Total number of onboarding steps
  static const int totalSteps = 22;

  /// Initialize the service and load persisted data
  Future<void> init() async {
    try {
      _box = await Hive.openBox(_boxName);
      await _loadData();
    } catch (e) {
      print('Error initializing OnboardingService: $e');
    }
  }

  /// Load data from local storage
  Future<void> _loadData() async {
    try {
      final String? jsonString = _box?.get(_dataKey);
      if (jsonString != null) {
        final Map<String, dynamic> json = jsonDecode(jsonString);
        _data = OnboardingData.fromJson(json);
      }
    } catch (e) {
      print('Error loading onboarding data: $e');
      _data = OnboardingData();
    }
  }

  /// Save data to local storage
  Future<void> _saveData() async {
    try {
      final String jsonString = jsonEncode(_data.toJson());
      await _box?.put(_dataKey, jsonString);
    } catch (e) {
      print('Error saving onboarding data: $e');
    }
  }

  /// Update phone number
  Future<void> setPhoneNumber(String phoneNumber) async {
    _data.phoneNumber = phoneNumber;
    await _saveData();
  }

  /// Update PIN code
  Future<void> setPinCode(String pinCode) async {
    _data.pinCode = pinCode;
    await _saveData();
  }

  /// Update business sector
  Future<void> setBusinessSector(String sector) async {
    _data.businessSector = sector;
    await _saveData();
  }

  /// Update business type
  Future<void> setBusinessType(String type) async {
    _data.businessType = type;
    await _saveData();
  }

  /// Update shop logo status
  Future<void> setShopLogoStatus(bool hasLogo) async {
    _data.hasShopLogo = hasLogo;
    await _saveData();
  }

  /// Update shop logo paths
  Future<void> setShopLogo(String path, {String? url}) async {
    _data.shopLogoPath = path;
    _data.shopLogoUrl = url;
    await _saveData();
  }

  /// Update shop name and description
  Future<void> setShopNameDescription(String name, String description) async {
    _data.shopName = name;
    _data.shopDescription = description;
    await _saveData();
  }

  /// Update shop location
  Future<void> setShopLocation(String address,
      {double? latitude, double? longitude}) async {
    _data.shopAddress = address;
    _data.shopLatitude = latitude;
    _data.shopLongitude = longitude;
    await _saveData();
  }

  /// Update shop phone
  Future<void> setShopPhone(String phone) async {
    _data.shopPhone = phone;
    await _saveData();
  }

  /// Add a new product
  Future<void> addProduct(ProductData product) async {
    _data.products.add(product);
    await _saveData();
  }

  /// Update existing product
  Future<void> updateProduct(int index, ProductData product) async {
    if (index >= 0 && index < _data.products.length) {
      _data.products[index] = product;
      await _saveData();
    }
  }

  /// Remove product
  Future<void> removeProduct(int index) async {
    if (index >= 0 && index < _data.products.length) {
      _data.products.removeAt(index);
      await _saveData();
    }
  }

  /// Get current product being edited (last in list)
  ProductData? getCurrentProduct() {
    if (_data.products.isEmpty) {
      return null;
    }
    return _data.products.last;
  }

  /// Create new product for editing
  ProductData createNewProduct() {
    final product = ProductData();
    return product;
  }

  /// Update the current product being edited (last in list)
  Future<void> updateCurrentProduct(ProductData product) async {
    if (_data.products.isNotEmpty) {
      _data.products[_data.products.length - 1] = product;
      await _saveData();
    }
  }

  /// Save current product if it's new (not yet in list)
  Future<void> saveCurrentProductIfNew(ProductData product) async {
    // If products list is empty or the last product is different, add it
    if (_data.products.isEmpty || _data.products.last != product) {
      _data.products.add(product);
      await _saveData();
    } else {
      // Update existing
      await updateCurrentProduct(product);
    }
  }

  /// Update pricing plan
  Future<void> setPricingPlan(String planName, double price) async {
    _data.planName = planName;
    _data.planPrice = price;
    await _saveData();
  }

  /// Update payment method
  Future<void> setPaymentMethod(String method) async {
    _data.paymentMethod = method;
    await _saveData();
  }

  /// Mark payment as completed
  Future<void> setPaymentCompleted(bool completed) async {
    _data.hasCompletedPayment = completed;
    await _saveData();
  }

  /// Update current step
  Future<void> setCurrentStep(int step) async {
    _data.currentStep = step;
    await _saveData();
  }

  /// Get progress percentage
  double getProgress() {
    return _data.currentStep / totalSteps;
  }

  /// Check if onboarding is complete
  bool isComplete() {
    return _data.hasCompletedPayment && _data.currentStep >= totalSteps;
  }

  /// Check if user has completed onboarding (persisted flag)
  bool hasCompletedOnboarding() {
    return _box?.get(_completedKey, defaultValue: false) ?? false;
  }

  /// Mark onboarding as fully completed (one-time flag)
  Future<void> markOnboardingCompleted() async {
    try {
      print('🔄 Marking onboarding as completed...');
      
      // Set the completion flag
      await _box?.put(_completedKey, true);
      
      // Force flush to disk
      await _box?.flush();
      
      // Update data
      _data.hasCompletedPayment = true;
      _data.currentStep = totalSteps;
      await _saveData();
      
      // Verify it was saved
      final isCompleted = _box?.get(_completedKey, defaultValue: false) ?? false;
      print('✅ Onboarding completion flag saved: $isCompleted');
      
      if (!isCompleted) {
        print('❌ WARNING: Completion flag was not saved properly!');
      }
    } catch (e) {
      print('❌ Error marking onboarding as completed: $e');
      rethrow;
    }
  }

  /// Clear all onboarding data (including completion flag)
  Future<void> clearData() async {
    _data.clear();
    await _box?.delete(_dataKey);
    await _box?.delete(_completedKey);
  }

  /// Validate current data for API submission
  /// Note: Payment is NOT required for shop creation
  bool validateForSubmission() {
    // Check required fields
    if (_data.phoneNumber == null || _data.phoneNumber!.isEmpty) return false;
    if (_data.businessSector == null || _data.businessSector!.isEmpty)
      return false;
    if (_data.businessType == null || _data.businessType!.isEmpty) return false;
    if (_data.shopName == null || _data.shopName!.isEmpty) return false;
    if (_data.shopDescription == null || _data.shopDescription!.isEmpty)
      return false;
    if (_data.shopPhone == null || _data.shopPhone!.isEmpty) return false;
    if (_data.products.isEmpty) return false;
    if (_data.planName == null || _data.planName!.isEmpty) return false;
    
    // Payment is NOT required - will be handled separately

    // Validate all products
    for (var product in _data.products) {
      if (!product.isValid()) return false;
    }

    return true;
  }

  /// Get detailed validation errors
  /// Returns a list of missing/invalid fields
  /// Note: Payment fields are NOT required for shop creation
  List<String> getValidationErrors() {
    List<String> errors = [];

    // Check required fields
    if (_data.phoneNumber == null || _data.phoneNumber!.isEmpty) {
      errors.add('❌ Numéro de téléphone manquant');
    }
    if (_data.businessSector == null || _data.businessSector!.isEmpty) {
      errors.add('❌ Secteur d\'activité manquant');
    }
    if (_data.businessType == null || _data.businessType!.isEmpty) {
      errors.add('❌ Type de business manquant');
    }
    if (_data.shopName == null || _data.shopName!.isEmpty) {
      errors.add('❌ Nom de la boutique manquant');
    }
    if (_data.shopDescription == null || _data.shopDescription!.isEmpty) {
      errors.add('❌ Description de la boutique manquante');
    }
    if (_data.shopPhone == null || _data.shopPhone!.isEmpty) {
      errors.add('❌ Téléphone de la boutique manquant');
    }
    if (_data.products.isEmpty) {
      errors.add('❌ Aucun produit ajouté (minimum 1 requis)');
    } else {
      // Validate each product
      for (int i = 0; i < _data.products.length; i++) {
        final product = _data.products[i];
        if (product.productName == null || product.productName!.length < 2) {
          errors.add('❌ Produit ${i + 1}: Nom invalide (min 2 caractères)');
        }
        if (product.productDescription == null || product.productDescription!.length < 10) {
          errors.add('❌ Produit ${i + 1}: Description invalide (min 10 caractères)');
        }
        if (product.productPrice == null || product.productPrice! < 0) {
          errors.add('❌ Produit ${i + 1}: Prix invalide');
        }
        if (product.productCategories.isEmpty) {
          errors.add('❌ Produit ${i + 1}: Aucune catégorie sélectionnée');
        }
      }
    }
    if (_data.planName == null || _data.planName!.isEmpty) {
      errors.add('❌ Forfait non sélectionné');
    }
    
    // Payment is NOT required for shop creation
    // It will be handled separately after shop is created

    return errors;
  }

  /// Get formatted data for API submission
  Map<String, dynamic> getSubmissionData() {
    return _data.toJson();
  }

  /// Get formatted data for onboarding completion API
  /// Formats the data to match the backend expected structure
  /// Note: Payment fields are excluded - payment will be handled separately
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
      // Provide default values if location was skipped
      'shopAddress': _data.shopAddress ?? 'Non spécifié',
      'shopLatitude': _data.shopLatitude ?? 0.0,
      'shopLongitude': _data.shopLongitude ?? 0.0,
      'shopLogoUrl': _data.shopLogoUrl,
      
      // Products array - formatted for backend
      'products': _data.products.map((product) => {
        'productName': product.productName,
        'productPrice': product.productPrice,
        'productImageUrl': product.productImageUrl,
        'productCategories': product.productCategories,
      }).toList(),
      
      // Subscription plan (without payment)
      'planName': _data.planName,
      'planPrice': _data.planPrice,
      
      // Payment will be handled separately via another API
      // 'hasCompletedPayment': false,  // Not included
      // 'paymentMethod': null,          // Not included
      
      'currentStep': _data.currentStep,
    };
  }

  /// Check if user has started onboarding
  bool hasStarted() {
    return _data.currentStep > 1 || _data.phoneNumber != null;
  }

  /// Get terminology based on business type (Product vs Service)
  String getProductTerm() {
    return _data.businessType == 'Services' ? 'service' : 'produit';
  }

  String getProductTermCapitalized() {
    return _data.businessType == 'Services' ? 'Service' : 'Produit';
  }

  String getProductTermPlural() {
    return _data.businessType == 'Services' ? 'services' : 'produits';
  }
}
