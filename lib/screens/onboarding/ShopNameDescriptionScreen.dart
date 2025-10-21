import 'package:flutter/material.dart';
import '../../core/RouterGenerator.dart';
import '../../core/services/OnboardingService.dart';
import '../../core/utils/ValidationUtils.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';
import '../../shared_components/onboarding/OnboardingScaffold.dart';
import '../../shared_components/onboarding/OnboardingTextField.dart';

/// Step 8: Shop Name & Description - Collect shop name and description
class ShopNameDescriptionScreen extends StatefulWidget {
  const ShopNameDescriptionScreen({Key? key}) : super(key: key);

  @override
  State<ShopNameDescriptionScreen> createState() =>
      _ShopNameDescriptionScreenState();
}

class _ShopNameDescriptionScreenState extends State<ShopNameDescriptionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _onboardingService = OnboardingService();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Pre-fill if data exists
    if (_onboardingService.data.shopName != null) {
      _nameController.text = _onboardingService.data.shopName!;
    }
    if (_onboardingService.data.shopDescription != null) {
      _descriptionController.text = _onboardingService.data.shopDescription!;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);

    try {
      await _onboardingService.setShopNameDescription(
        _nameController.text.trim(),
        _descriptionController.text.trim(),
      );
      await _onboardingService.setCurrentStep(8);

      if (!mounted) return;

      Navigator.pushNamed(
        context,
        RouterGenerator.onboardingShopLocationRoute,
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      currentStep: 8,
      title: 'Votre boutique',
      subtitle: 'Donnez un nom et décrivez votre boutique',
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
                      label: 'Nom de la boutique',
                      hint: 'Ex: Boutique Élégance',
                      controller: _nameController,
                      validator: ValidationUtils.validateShopName,
                      maxLength: 100,
                      prefixIcon: const Icon(Icons.store),
                    ),

                    const SizedBox(height: 24),

                    OnboardingTextArea(
                      label: 'Description',
                      hint:
                          'Décrivez votre boutique et ce que vous proposez...',
                      controller: _descriptionController,
                      validator: ValidationUtils.validateShopDescription,
                      maxLength: 500,
                      maxLines: 6,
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
                            '"Boutique spécialisée dans la vente de vêtements africains modernes. '
                            'Nous proposons des tissus de qualité et des créations uniques pour toutes occasions."',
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
