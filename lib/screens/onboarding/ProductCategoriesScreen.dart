import 'package:flutter/material.dart';
import '../../core/RouterGenerator.dart';
import '../../core/services/OnboardingService.dart';
import '../../core/utils/ValidationUtils.dart';
import '../../models/onboarding/OnboardingData.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';
import '../../shared_components/onboarding/OnboardingScaffold.dart';

/// Step 16: Product Categories - Select product/service categories
class ProductCategoriesScreen extends StatefulWidget {
  const ProductCategoriesScreen({Key? key}) : super(key: key);

  @override
  State<ProductCategoriesScreen> createState() =>
      _ProductCategoriesScreenState();
}

class _ProductCategoriesScreenState extends State<ProductCategoriesScreen> {
  final _onboardingService = OnboardingService();
  final _customCategoryController = TextEditingController();
  bool _isLoading = false;
  late ProductData _currentProduct;
  List<String> _selectedCategories = [];

  // Predefined categories
  final List<String> _availableCategories = [
    'Mode & Vêtements',
    'Alimentation',
    'Électronique',
    'Maison & Décoration',
    'Beauté & Cosmétiques',
    'Sport & Loisirs',
    'Artisanat',
    'Services professionnels',
    'Éducation & Formation',
    'Santé & Bien-être',
    'Agriculture',
    'Automobile',
  ];

  @override
  void initState() {
    super.initState();
    _currentProduct = _onboardingService.getCurrentProduct() ??
        _onboardingService.createNewProduct();

    _selectedCategories = List.from(_currentProduct.productCategories);
  }

  @override
  void dispose() {
    _customCategoryController.dispose();
    super.dispose();
  }

  void _toggleCategory(String category) {
    setState(() {
      if (_selectedCategories.contains(category)) {
        _selectedCategories.remove(category);
      } else {
        if (_selectedCategories.length < 5) {
          _selectedCategories.add(category);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Maximum 5 catégories autorisées'),
              backgroundColor: Colors.orange,
            ),
          );
        }
      }
    });
  }

  void _addCustomCategory() {
    final category = _customCategoryController.text.trim();
    if (category.isEmpty) return;

    if (_selectedCategories.length >= 5) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Maximum 5 catégories autorisées'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    if (_selectedCategories.contains(category) ||
        _availableCategories.contains(category)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cette catégorie existe déjà'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() {
      _selectedCategories.add(category);
      _customCategoryController.clear();
    });
  }

  Future<void> _continue() async {
    final validation = ValidationUtils.validateCategories(_selectedCategories);
    if (validation != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(validation),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      _currentProduct.productCategories = _selectedCategories;

      // Add product to the list if it's new
      if (_onboardingService.getCurrentProduct() == null) {
        await _onboardingService.addProduct(_currentProduct);
      } else {
        // Update existing product
        final index = _onboardingService.data.products.length - 1;
        await _onboardingService.updateProduct(index, _currentProduct);
      }

      await _onboardingService.setCurrentStep(16);

      if (!mounted) return;

      Navigator.pushNamed(
        context,
        RouterGenerator.onboardingAddMoreProductsRoute,
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final productTerm = _onboardingService.getProductTerm();
    final productTermCap = _onboardingService.getProductTermCapitalized();

    return OnboardingScaffold(
      currentStep: 16,
      title: 'Catégories',
      subtitle: 'Sélectionnez jusqu\'à 5 catégories pour votre $productTerm',
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Selected count
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _selectedCategories.isNotEmpty
                          ? const Color(0xFF4CAF50).withOpacity(0.1)
                          : Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.category,
                          color: _selectedCategories.isNotEmpty
                              ? Colors.green[700]
                              : Colors.grey[600],
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${_selectedCategories.length}/5 catégories sélectionnées',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: _selectedCategories.isNotEmpty
                                ? Colors.green[900]
                                : Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Categories grid
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: _availableCategories.map((category) {
                      final isSelected = _selectedCategories.contains(category);
                      return _buildCategoryChip(category, isSelected);
                    }).toList(),
                  ),

                  const SizedBox(height: 24),

                  // Custom category input
                  Text(
                    'Ajouter une catégorie personnalisée',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[700],
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _customCategoryController,
                          decoration: InputDecoration(
                            hintText: 'Nom de la catégorie',
                            filled: true,
                            fillColor: Colors.grey[50],
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.grey[300]!),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.grey[300]!),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: Color(0xFF4CAF50),
                                width: 2,
                              ),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 16,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      IconButton(
                        onPressed: _addCustomCategory,
                        icon: const Icon(Icons.add_circle),
                        color: const Color(0xFF4CAF50),
                        iconSize: 40,
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Selected categories
                  if (_selectedCategories.isNotEmpty) ...[
                    Text(
                      'Catégories sélectionnées',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _selectedCategories.map((category) {
                        return Chip(
                          label: Text(category),
                          deleteIcon: const Icon(Icons.close, size: 18),
                          onDeleted: () => _toggleCategory(category),
                          backgroundColor: const Color(0xFF4CAF50),
                          labelStyle: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ],
              ),
            ),
          ),

          // Bottom button
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: OnboardingButton(
              text: 'Continuer',
              onPressed: _continue,
              isLoading: _isLoading,
              isEnabled: _selectedCategories.isNotEmpty && !_isLoading,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String category, bool isSelected) {
    return GestureDetector(
      onTap: () => _toggleCategory(category),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF4CAF50).withOpacity(0.1)
              : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? const Color(0xFF4CAF50) : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              category,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? const Color(0xFF4CAF50) : Colors.black87,
              ),
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              const Icon(
                Icons.check_circle,
                size: 18,
                color: Color(0xFF4CAF50),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
