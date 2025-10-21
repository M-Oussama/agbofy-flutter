import 'package:flutter/material.dart';
import '../../core/RouterGenerator.dart';
import '../../core/services/OnboardingService.dart';
import '../../core/utils/ValidationUtils.dart';
import '../../models/onboarding/OnboardingData.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';
import '../../shared_components/onboarding/OnboardingScaffold.dart';
import '../../shared_components/onboarding/OnboardingTextField.dart';

/// Step 13: Product Name - Collect product/service name
class ProductNameScreen extends StatefulWidget {
  const ProductNameScreen({Key? key}) : super(key: key);

  @override
  State<ProductNameScreen> createState() => _ProductNameScreenState();
}

class _ProductNameScreenState extends State<ProductNameScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _onboardingService = OnboardingService();
  bool _isLoading = false;
  late ProductData _currentProduct;

  @override
  void initState() {
    super.initState();
    _currentProduct = _onboardingService.getCurrentProduct() ??
        _onboardingService.createNewProduct();

    if (_currentProduct.productName != null) {
      _nameController.text = _currentProduct.productName!;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);

    try {
      _currentProduct.productName = _nameController.text.trim();
      
      // Save the product data to OnboardingService
      await _onboardingService.saveCurrentProductIfNew(_currentProduct);
      await _onboardingService.setCurrentStep(13);

      if (!mounted) return;

      Navigator.pushNamed(
        context,
        RouterGenerator.onboardingProductDescriptionRoute,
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
      currentStep: 13,
      title: 'Nom du $productTerm',
      subtitle: 'Quel est le nom de votre $productTerm ?',
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  children: [
                    OnboardingTextField(
                      label: 'Nom du $productTerm',
                      hint: productTerm == 'produit'
                          ? 'Ex: Robe africaine élégante'
                          : 'Ex: Consultation juridique',
                      controller: _nameController,
                      validator: (value) => ValidationUtils.validateProductName(
                        value,
                        type: productTerm,
                      ),
                      maxLength: 100,
                      prefixIcon: Icon(
                        productTerm == 'produit'
                            ? Icons.shopping_bag_outlined
                            : Icons.work_outline,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Example box
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.green[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.green[100]!,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.lightbulb_outline,
                                color: Colors.green[700],
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Conseils',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.green[900],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '• Soyez clair et descriptif\n'
                            '• Utilisez des mots-clés pertinents\n'
                            '• Évitez les abréviations',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.green[800],
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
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
                isEnabled: !_isLoading,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
