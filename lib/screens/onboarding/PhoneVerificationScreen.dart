import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/RouterGenerator.dart';
import '../../core/services/OnboardingService.dart';
import '../../core/utils/ValidationUtils.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';
import '../../shared_components/onboarding/OnboardingScaffold.dart';
import '../../shared_components/onboarding/OnboardingTextField.dart';

/// Step 2: Phone Verification Screen - Collect and verify user's phone number
class PhoneVerificationScreen extends StatefulWidget {
  const PhoneVerificationScreen({Key? key}) : super(key: key);

  @override
  State<PhoneVerificationScreen> createState() =>
      _PhoneVerificationScreenState();
}

class _PhoneVerificationScreenState extends State<PhoneVerificationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _onboardingService = OnboardingService();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Pre-fill if data exists
    if (_onboardingService.data.phoneNumber != null) {
      _phoneController.text = _onboardingService.data.phoneNumber!;
    }
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);

    try {
      // Format phone number
      final phone = ValidationUtils.formatPhoneNumber(_phoneController.text);

      // Save phone number
      await _onboardingService.setPhoneNumber(phone);
      await _onboardingService.setCurrentStep(2);

      // TODO: Call API to send SMS PIN code
      // await _sendSmsVerification(phone);

      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      if (!mounted) return;

      // Navigate to PIN verification
      Navigator.pushNamed(
        context,
        RouterGenerator.onboardingPinVerificationRoute,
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
    return OnboardingScaffold(
      currentStep: 2,
      title: 'Votre numéro de téléphone',
      subtitle: 'Nous vous enverrons un code de vérification par SMS',
      canGoBack: true,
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
                              'Un code de vérification à 6 chiffres sera envoyé à ce numéro',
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
