/// Onboarding data model - Complete data structure for the onboarding process
class OnboardingData {
  // User Authentication Data
  String? phoneNumber;
  String? pinCode;

  // Business Information
  String? businessSector;
  String? businessType; // "Produits" or "Services"

  // Shop Data
  bool hasShopLogo = false;
  String? shopLogoPath;
  String? shopLogoUrl;
  String? shopName;
  String? shopDescription;
  String? shopAddress;
  double? shopLatitude;
  double? shopLongitude;
  String? shopPhone;

  // Products/Services List
  List<ProductData> products = [];

  // Payment Data
  String? planName;
  double? planPrice;
  String? paymentMethod;
  bool hasCompletedPayment = false;

  // Current step tracking
  int currentStep = 1;

  OnboardingData();

  /// Convert to JSON for API submission
  Map<String, dynamic> toJson() {
    return {
      'phoneNumber': phoneNumber,
      'pinCode': pinCode,
      'businessSector': businessSector,
      'businessType': businessType,
      'hasShopLogo': hasShopLogo,
      'shopLogoPath': shopLogoPath,
      'shopLogoUrl': shopLogoUrl,
      'shopName': shopName,
      'shopDescription': shopDescription,
      'shopAddress': shopAddress,
      'shopLatitude': shopLatitude,
      'shopLongitude': shopLongitude,
      'shopPhone': shopPhone,
      'products': products.map((p) => p.toJson()).toList(),
      'planName': planName,
      'planPrice': planPrice,
      'paymentMethod': paymentMethod,
      'hasCompletedPayment': hasCompletedPayment,
      'currentStep': currentStep,
    };
  }

  /// Create from JSON (for local persistence)
  factory OnboardingData.fromJson(Map<String, dynamic> json) {
    final data = OnboardingData();
    data.phoneNumber = json['phoneNumber'];
    data.pinCode = json['pinCode'];
    data.businessSector = json['businessSector'];
    data.businessType = json['businessType'];
    data.hasShopLogo = json['hasShopLogo'] ?? false;
    data.shopLogoPath = json['shopLogoPath'];
    data.shopLogoUrl = json['shopLogoUrl'];
    data.shopName = json['shopName'];
    data.shopDescription = json['shopDescription'];
    data.shopAddress = json['shopAddress'];
    data.shopLatitude = json['shopLatitude'];
    data.shopLongitude = json['shopLongitude'];
    data.shopPhone = json['shopPhone'];
    data.products = (json['products'] as List<dynamic>?)
            ?.map((p) => ProductData.fromJson(p))
            .toList() ??
        [];
    data.planName = json['planName'];
    data.planPrice = json['planPrice'];
    data.paymentMethod = json['paymentMethod'];
    data.hasCompletedPayment = json['hasCompletedPayment'] ?? false;
    data.currentStep = json['currentStep'] ?? 1;
    return data;
  }

  /// Clear all data
  void clear() {
    phoneNumber = null;
    pinCode = null;
    businessSector = null;
    businessType = null;
    hasShopLogo = false;
    shopLogoPath = null;
    shopLogoUrl = null;
    shopName = null;
    shopDescription = null;
    shopAddress = null;
    shopLatitude = null;
    shopLongitude = null;
    shopPhone = null;
    products.clear();
    planName = null;
    planPrice = null;
    paymentMethod = null;
    hasCompletedPayment = false;
    currentStep = 1;
  }
}

/// Product/Service data model
class ProductData {
  bool hasProductImage = false;
  String? productImagePath;
  String? productImageUrl;
  String? productName;
  String? productDescription;
  double? productPrice;
  List<String> productCategories = [];

  ProductData();

  Map<String, dynamic> toJson() {
    return {
      'hasProductImage': hasProductImage,
      'productImagePath': productImagePath,
      'productImageUrl': productImageUrl,
      'productName': productName,
      'productDescription': productDescription,
      'productPrice': productPrice,
      'productCategories': productCategories,
    };
  }

  factory ProductData.fromJson(Map<String, dynamic> json) {
    final product = ProductData();
    product.hasProductImage = json['hasProductImage'] ?? false;
    product.productImagePath = json['productImagePath'];
    product.productImageUrl = json['productImageUrl'];
    product.productName = json['productName'];
    product.productDescription = json['productDescription'];
    product.productPrice = json['productPrice'];
    product.productCategories =
        (json['productCategories'] as List<dynamic>?)?.cast<String>() ?? [];
    return product;
  }

  /// Validate product data
  bool isValid() {
    return productName != null &&
        productName!.length >= 2 &&
        productDescription != null &&
        productDescription!.length >= 10 &&
        productPrice != null &&
        productPrice! >= 0 &&
        productCategories.isNotEmpty;
  }
}

/// Pricing plan model
class PricingPlan {
  final String name;
  final double price;
  final List<String> features;
  final bool isPopular;

  PricingPlan({
    required this.name,
    required this.price,
    required this.features,
    this.isPopular = false,
  });

  static List<PricingPlan> getPlans() {
    return [
      PricingPlan(
        name: 'Basic',
        price: 5000,
        features: [
          'Jusqu\'à 50 produits',
          'Support par email',
          'Thème standard',
          'Statistiques basiques',
        ],
      ),
      PricingPlan(
        name: 'Pro',
        price: 15000,
        isPopular: true,
        features: [
          'Produits illimités',
          'Support prioritaire',
          'Thèmes personnalisés',
          'Statistiques avancées',
          'Notifications push',
        ],
      ),
      PricingPlan(
        name: 'Premium',
        price: 30000,
        features: [
          'Tout du plan Pro',
          'Support 24/7',
          'Design sur mesure',
          'Intégrations avancées',
          'Manager dédié',
        ],
      ),
    ];
  }
}

/// Business sectors available
class BusinessSectors {
  static const List<Map<String, String>> sectors = [
    {'name': 'Agriculture', 'icon': '🌾'},
    {'name': 'Commerce', 'icon': '🛍️'},
    {'name': 'Services', 'icon': '💼'},
    {'name': 'Artisanat', 'icon': '🎨'},
    {'name': 'Restauration', 'icon': '🍽️'},
    {'name': 'Technologie', 'icon': '💻'},
    {'name': 'Santé', 'icon': '⚕️'},
    {'name': 'Éducation', 'icon': '📚'},
    {'name': 'Transport', 'icon': '🚗'},
    {'name': 'Autre', 'icon': '📦'},
  ];
}

/// Payment methods available
class PaymentMethods {
  static const List<Map<String, String>> methods = [
    {'name': 'Wave', 'icon': '💙'},
  ];
}
