/// Validation utilities for onboarding forms
class ValidationUtils {
  /// Validate phone number (Togo format)
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le numéro de téléphone est requis';
    }

    // Remove spaces and special characters
    final cleaned = value.replaceAll(RegExp(r'[^\d+]'), '');

    // Check if it's a valid Togo phone number
    // Togo uses +228 country code, followed by 8 digits
    if (cleaned.length < 8) {
      return 'Numéro de téléphone invalide';
    }

    // Check if contains only digits (after country code)
    final phoneDigits = cleaned.replaceAll('+228', '').replaceAll('+', '');
    if (!RegExp(r'^\d{8,}$').hasMatch(phoneDigits)) {
      return 'Le numéro doit contenir uniquement des chiffres';
    }

    return null;
  }

  /// Validate PIN code (4 digits)
  static String? validatePin(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le code PIN est requis';
    }

    if (value.length != 4) {
      return 'Le code PIN doit contenir 4 chiffres';
    }

    if (!RegExp(r'^\d{4}$').hasMatch(value)) {
      return 'Le code PIN doit contenir uniquement des chiffres';
    }

    return null;
  }

  /// Validate shop name
  static String? validateShopName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le nom de la boutique est requis';
    }

    if (value.trim().length < 2) {
      return 'Le nom doit contenir au moins 2 caractères';
    }

    if (value.length > 100) {
      return 'Le nom ne peut pas dépasser 100 caractères';
    }

    return null;
  }

  /// Validate shop description
  static String? validateShopDescription(String? value) {
    if (value == null || value.isEmpty) {
      return 'La description est requise';
    }

    if (value.trim().length < 10) {
      return 'La description doit contenir au moins 10 caractères';
    }

    if (value.length > 500) {
      return 'La description ne peut pas dépasser 500 caractères';
    }

    return null;
  }

  /// Validate product name
  static String? validateProductName(String? value, {String type = 'produit'}) {
    if (value == null || value.isEmpty) {
      return 'Le nom du $type est requis';
    }

    if (value.trim().length < 2) {
      return 'Le nom doit contenir au moins 2 caractères';
    }

    if (value.length > 100) {
      return 'Le nom ne peut pas dépasser 100 caractères';
    }

    return null;
  }

  /// Validate product description
  static String? validateProductDescription(String? value,
      {String type = 'produit'}) {
    if (value == null || value.isEmpty) {
      return 'La description du $type est requise';
    }

    if (value.trim().length < 10) {
      return 'La description doit contenir au moins 10 caractères';
    }

    if (value.length > 500) {
      return 'La description ne peut pas dépasser 500 caractères';
    }

    return null;
  }

  /// Validate product price
  static String? validatePrice(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le prix est requis';
    }

    final price = double.tryParse(value.replaceAll(',', '.'));
    if (price == null) {
      return 'Prix invalide';
    }

    if (price < 0) {
      return 'Le prix ne peut pas être négatif';
    }

    return null;
  }

  /// Validate categories selection
  static String? validateCategories(List<String>? categories) {
    if (categories == null || categories.isEmpty) {
      return 'Veuillez sélectionner au moins une catégorie';
    }

    if (categories.length > 5) {
      return 'Maximum 5 catégories autorisées';
    }

    return null;
  }

  /// Validate address (optional but recommended)
  static String? validateAddress(String? value, {bool required = false}) {
    if (!required && (value == null || value.isEmpty)) {
      return null; // Optional field
    }

    if (required && (value == null || value.isEmpty)) {
      return 'L\'adresse est requise';
    }

    if (value != null && value.length > 200) {
      return 'L\'adresse ne peut pas dépasser 200 caractères';
    }

    return null;
  }

  /// Format phone number for display
  static String formatPhoneNumber(String phone) {
    // Remove all non-digit characters except +
    final cleaned = phone.replaceAll(RegExp(r'[^\d+]'), '');

    // Add +228 if not present
    String formatted = cleaned;
    if (!formatted.startsWith('+228')) {
      if (formatted.startsWith('228')) {
        formatted = '+$formatted';
      } else {
        formatted = '+228$formatted';
      }
    }

    // Format as +228 XX XX XX XX
    if (formatted.length >= 12) {
      return '${formatted.substring(0, 4)} ${formatted.substring(4, 6)} ${formatted.substring(6, 8)} ${formatted.substring(8, 10)} ${formatted.substring(10)}';
    }

    return formatted;
  }

  /// Format price for display
  static String formatPrice(double price) {
    return '${price.toStringAsFixed(0)} FCFA';
  }

  /// Parse price from string
  static double? parsePrice(String value) {
    final cleaned = value.replaceAll(RegExp(r'[^\d.,]'), '');
    return double.tryParse(cleaned.replaceAll(',', '.'));
  }

  /// Validate email (optional for future use)
  static String? validateEmail(String? value, {bool required = false}) {
    if (!required && (value == null || value.isEmpty)) {
      return null;
    }

    if (required && (value == null || value.isEmpty)) {
      return 'L\'email est requis';
    }

    if (value != null && !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'Email invalide';
    }

    return null;
  }
}
