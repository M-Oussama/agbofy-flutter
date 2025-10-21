import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/RouterGenerator.dart';
import '../../core/services/OnboardingService.dart';
import '../../core/utils/ValidationUtils.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';
import '../../shared_components/onboarding/OnboardingScaffold.dart';
import '../../shared_components/onboarding/OnboardingTextField.dart';

/// Step 10: Shop Contact Phone - Collect shop contact phone number
class ShopPhoneScreen extends StatefulWidget {
  const ShopPhoneScreen({Key? key}) : super(key: key);

  @override
  State<ShopPhoneScreen> createState() => _ShopPhoneScreenState();
}

class _ShopPhoneScreenState extends State<ShopPhoneScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _onboardingService = OnboardingService();
  bool _isLoading = false;
  bool _useSamePhone = false;

  @override
  void initState() {
    super.initState();
    // Pre-fill if data exists
    if (_onboardingService.data.shopPhone != null) {
      _phoneController.text = _onboardingService.data.shopPhone!;
    }
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _useSamePhoneNumber() {
    final userPhone = _onboardingService.data.phoneNumber;
    if (userPhone != null) {
      setState(() {
        _phoneController.text = userPhone.replaceAll('+225', '').trim();
        _useSamePhone = true;
      });
    }
  }

  Future<void> _continue() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);

    try {
      final phone = ValidationUtils.formatPhoneNumber(_phoneController.text);

      await _onboardingService.setShopPhone(phone);
      await _onboardingService.setCurrentStep(10);

      if (!mounted) return;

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

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      currentStep: 10,
      title: 'Contact de la boutique',
      subtitle: 'Numéro de téléphone pour contacter votre boutique',
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    OnboardingTextField(
                      label: 'Numéro de téléphone',
                      hint: 'Ex: 90 12 34 56',
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      validator: ValidationUtils.validatePhone,
                      prefixIcon: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              '🇨🇮',
                              style: TextStyle(fontSize: 20),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '+225',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[700],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 1,
                              height: 24,
                              color: Colors.grey[300],
                            ),
                          ],
                        ),
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(8),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Use same phone button
                    OutlinedButton.icon(
                      onPressed: _useSamePhoneNumber,
                      icon: const Icon(Icons.phone),
                      label: const Text('Utiliser mon numéro personnel'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF4CAF50),
                        side: const BorderSide(
                          color: Color(0xFF4CAF50),
                          width: 2,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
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
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: Colors.blue[700],
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Ce numéro sera visible par vos clients pour vous contacter',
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
