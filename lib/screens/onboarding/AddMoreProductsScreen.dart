import 'package:flutter/material.dart';
import '../../core/RouterGenerator.dart';
import '../../core/services/OnboardingService.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';
import '../../shared_components/onboarding/OnboardingScaffold.dart';

/// Step 17: Add More Products - Option to add more products or continue
class AddMoreProductsScreen extends StatefulWidget {
  const AddMoreProductsScreen({Key? key}) : super(key: key);

  @override
  State<AddMoreProductsScreen> createState() => _AddMoreProductsScreenState();
}

class _AddMoreProductsScreenState extends State<AddMoreProductsScreen> {
  final _onboardingService = OnboardingService();
  bool _isLoading = false;

  Future<void> _addAnother() async {
    setState(() => _isLoading = true);

    try {
      // Create a new product for the next iteration
      _onboardingService.createNewProduct();
      await _onboardingService.setCurrentStep(11);

      if (!mounted) return;

      // Go back to product image question (loop)
      Navigator.pushNamed(
        context,
        RouterGenerator.onboardingProductImageQuestionRoute,
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _continue() async {
    setState(() => _isLoading = true);

    try {
      await _onboardingService.setCurrentStep(17);

      if (!mounted) return;

      Navigator.pushNamed(
        context,
        RouterGenerator.onboardingAppPreviewRoute,
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final products = _onboardingService.data.products;
    final productTerm = _onboardingService.getProductTermPlural();

    return OnboardingScaffold(
      currentStep: 17,
      title: 'Vos $productTerm',
      subtitle: 'Voulez-vous ajouter d\'autres $productTerm ?',
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  // Summary card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF4CAF50), Color(0xFF45A049)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF4CAF50).withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.check_circle_outline,
                          size: 60,
                          color: Colors.white,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '${products.length} ${products.length > 1 ? productTerm : _onboardingService.getProductTerm()} ajouté${products.length > 1 ? 's' : ''}',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Excellent début !',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Products list
                  ...products.asMap().entries.map((entry) {
                    final index = entry.key;
                    final product = entry.value;
                    return _buildProductCard(product, index);
                  }).toList(),

                  const SizedBox(height: 24),

                  // Info box
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.blue[100]!,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Colors.blue[700],
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Vous pourrez ajouter plus de $productTerm après la création de votre boutique',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.blue[900],
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom buttons
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                OnboardingButton(
                  text: 'Continuer vers l\'aperçu',
                  icon: Icons.arrow_forward,
                  onPressed: _continue,
                  isLoading: _isLoading,
                  isEnabled: !_isLoading,
                ),
                const SizedBox(height: 16),
                OnboardingSecondaryButton(
                  text: 'Ajouter un autre ${_onboardingService.getProductTerm()}',
                  icon: Icons.add,
                  onPressed: _isLoading ? null : _addAnother,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(product, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Image placeholder or icon
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: product.hasProductImage
                ? const Icon(Icons.image, color: Colors.grey)
                : const Icon(Icons.inventory_2_outlined, color: Colors.grey),
          ),

          const SizedBox(width: 16),

          // Product info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.productName ?? 'Sans nom',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  '${product.productPrice?.toStringAsFixed(0) ?? '0'} FCFA',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${product.productCategories.length} catégorie${product.productCategories.length > 1 ? 's' : ''}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),

          // Number badge
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: const Color(0xFF4CAF50),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '${index + 1}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
