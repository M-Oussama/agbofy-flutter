import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/RouterGenerator.dart';
import '../../core/services/OnboardingService.dart';
import '../../core/utils/ValidationUtils.dart';
import '../../models/onboarding/OnboardingData.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';
import '../../shared_components/onboarding/OnboardingScaffold.dart';
import '../../shared_components/onboarding/OnboardingTextField.dart';

/// Step 15: Product Price - Collect product/service price
class ProductPriceScreen extends StatefulWidget {
  const ProductPriceScreen({Key? key}) : super(key: key);

  @override
  State<ProductPriceScreen> createState() => _ProductPriceScreenState();
}

class _ProductPriceScreenState extends State<ProductPriceScreen> {
  final _formKey = GlobalKey<FormState>();
  final _priceController = TextEditingController();
  final _onboardingService = OnboardingService();
  bool _isLoading = false;
  late ProductData _currentProduct;

  @override
  void initState() {
    super.initState();
    _currentProduct = _onboardingService.getCurrentProduct() ??
        _onboardingService.createNewProduct();

    if (_currentProduct.productPrice != null) {
      _priceController.text = _currentProduct.productPrice!.toStringAsFixed(0);
    }
  }

  @override
  void dispose() {
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);

    try {
      final price = ValidationUtils.parsePrice(_priceController.text);
      if (price == null) {
        throw Exception('Prix invalide');
      }

      _currentProduct.productPrice = price;
      
      // Save the product data to OnboardingService
      await _onboardingService.updateCurrentProduct(_currentProduct);
      await _onboardingService.setCurrentStep(15);

      if (!mounted) return;

      Navigator.pushNamed(
        context,
        RouterGenerator.onboardingProductCategoriesRoute,
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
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
      currentStep: 15,
      title: 'Prix du $productTerm',
      subtitle: 'Quel est le prix de votre $productTerm ?',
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
                      label: 'Prix',
                      hint: '0',
                      controller: _priceController,
                      keyboardType: TextInputType.number,
                      validator: ValidationUtils.validatePrice,
                      prefixIcon: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.attach_money,
                              color: Colors.grey[700],
                            ),
                          ],
                        ),
                      ),
                      suffixIcon: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Center(
                          widthFactor: 1.0,
                          child: Text(
                            'FCFA',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[700],
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Price preview
                    if (_priceController.text.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF4CAF50).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFF4CAF50).withOpacity(0.3),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: Colors.green[700],
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Prix: ${ValidationUtils.formatPrice(
                                ValidationUtils.parsePrice(_priceController.text) ?? 0,
                              )}',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.green[900],
                              ),
                            ),
                          ],
                        ),
                      ),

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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: Colors.blue[700],
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Conseils de tarification :',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.blue[900],
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '• Vérifiez les prix du marché\n'
                                  '• Considérez vos coûts\n'
                                  '• Vous pourrez modifier le prix plus tard',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.blue[800],
                                    height: 1.5,
                                  ),
                                ),
                              ],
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
