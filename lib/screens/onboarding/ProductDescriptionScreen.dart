import 'package:flutter/material.dart';
import '../../core/RouterGenerator.dart';
import '../../core/services/OnboardingService.dart';
import '../../core/utils/ValidationUtils.dart';
import '../../models/onboarding/OnboardingData.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';
import '../../shared_components/onboarding/OnboardingScaffold.dart';
import '../../shared_components/onboarding/OnboardingTextField.dart';

/// Step 14: Product Description - Collect product/service description
class ProductDescriptionScreen extends StatefulWidget {
  const ProductDescriptionScreen({Key? key}) : super(key: key);

  @override
  State<ProductDescriptionScreen> createState() =>
      _ProductDescriptionScreenState();
}

class _ProductDescriptionScreenState extends State<ProductDescriptionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _descriptionController = TextEditingController();
  final _onboardingService = OnboardingService();
  bool _isLoading = false;
  late ProductData _currentProduct;

  @override
  void initState() {
    super.initState();
    _currentProduct = _onboardingService.getCurrentProduct() ??
        _onboardingService.createNewProduct();

    if (_currentProduct.productDescription != null) {
      _descriptionController.text = _currentProduct.productDescription!;
    }
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);

    try {
      _currentProduct.productDescription = _descriptionController.text.trim();
      
      // Save the product data to OnboardingService
      await _onboardingService.updateCurrentProduct(_currentProduct);
      await _onboardingService.setCurrentStep(14);

      if (!mounted) return;

      Navigator.pushNamed(
        context,
        RouterGenerator.onboardingProductPriceRoute,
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
      currentStep: 14,
      title: 'Description du $productTerm',
      subtitle: 'Décrivez votre $productTerm en détail',
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  children: [
                    OnboardingTextArea(
                      label: 'Description',
                      hint: 'Décrivez les caractéristiques, avantages, utilisation...',
                      controller: _descriptionController,
                      validator: (value) =>
                          ValidationUtils.validateProductDescription(
                        value,
                        type: productTerm,
                      ),
                      maxLength: 500,
                      maxLines: 8,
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
                                'Exemple de description',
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
                            productTerm == 'produit'
                                ? '"Magnifique robe africaine en wax de qualité supérieure. '
                                    'Tailles disponibles : S à XL. Parfaite pour les cérémonies et événements spéciaux."'
                                : '"Consultation juridique professionnelle pour particuliers et entreprises. '
                                    'Expertise en droit des affaires et droit civil. Rendez-vous sur place ou en ligne."',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.green[800],
                              height: 1.5,
                              fontStyle: FontStyle.italic,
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
