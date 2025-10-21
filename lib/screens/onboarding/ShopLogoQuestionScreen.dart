import 'package:flutter/material.dart';
import '../../core/RouterGenerator.dart';
import '../../core/services/OnboardingService.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';
import '../../shared_components/onboarding/OnboardingScaffold.dart';

/// Step 6: Shop Logo Question - Ask if user has a shop logo
class ShopLogoQuestionScreen extends StatefulWidget {
  const ShopLogoQuestionScreen({Key? key}) : super(key: key);

  @override
  State<ShopLogoQuestionScreen> createState() => _ShopLogoQuestionScreenState();
}

class _ShopLogoQuestionScreenState extends State<ShopLogoQuestionScreen> {
  final _onboardingService = OnboardingService();
  bool _isLoading = false;

  Future<void> _handleYes() async {
    setState(() => _isLoading = true);

    try {
      await _onboardingService.setShopLogoStatus(true);
      await _onboardingService.setCurrentStep(6);

      if (!mounted) return;

      Navigator.pushNamed(
        context,
        RouterGenerator.onboardingShopLogoUploadRoute,
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _handleNo() async {
    setState(() => _isLoading = true);

    try {
      await _onboardingService.setShopLogoStatus(false);
      await _onboardingService.setCurrentStep(7);

      if (!mounted) return;

      Navigator.pushNamed(
        context,
        RouterGenerator.onboardingShopNameDescriptionRoute,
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
      currentStep: 6,
      title: 'Logo de votre boutique',
      subtitle: 'Avez-vous un logo pour votre boutique ?',
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Illustration
                  Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.image_outlined,
                      size: 80,
                      color: Colors.grey[400],
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Info text
                  Text(
                    'Un logo aide vos clients à reconnaître votre marque',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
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
                  text: 'Oui, j\'ai un logo',
                  icon: Icons.upload_file,
                  onPressed: _handleYes,
                  isLoading: _isLoading,
                  isEnabled: !_isLoading,
                ),

                const SizedBox(height: 16),

                OnboardingSecondaryButton(
                  text: 'Non, j\'en ajouterai un plus tard',
                  onPressed: _isLoading ? null : _handleNo,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
