import 'package:flutter/material.dart';
import '../../core/RouterGenerator.dart';
import '../../core/services/OnboardingService.dart';
import '../../models/onboarding/OnboardingData.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';
import '../../shared_components/onboarding/OnboardingScaffold.dart';

/// Step 11: Product Image Question - Ask if user has product/service image
class ProductImageQuestionScreen extends StatefulWidget {
  const ProductImageQuestionScreen({Key? key}) : super(key: key);

  @override
  State<ProductImageQuestionScreen> createState() =>
      _ProductImageQuestionScreenState();
}

class _ProductImageQuestionScreenState
    extends State<ProductImageQuestionScreen> {
  final _onboardingService = OnboardingService();
  bool _isLoading = false;
  late ProductData _currentProduct;

  @override
  void initState() {
    super.initState();
    // Create new product or get existing
    _currentProduct = _onboardingService.getCurrentProduct() ??
        _onboardingService.createNewProduct();
  }

  Future<void> _handleYes() async {
    setState(() => _isLoading = true);

    try {
      _currentProduct.hasProductImage = true;
      await _onboardingService.setCurrentStep(11);

      if (!mounted) return;

      Navigator.pushNamed(
        context,
        RouterGenerator.onboardingProductImageUploadRoute,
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
      _currentProduct.hasProductImage = false;
      await _onboardingService.setCurrentStep(12);

      if (!mounted) return;

      Navigator.pushNamed(
        context,
        RouterGenerator.onboardingProductNameRoute,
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
      currentStep: 11,
      title: 'Photo de votre $productTerm',
      subtitle: 'Avez-vous une photo de votre $productTerm ?',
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
                      Icons.photo_camera_outlined,
                      size: 80,
                      color: Colors.grey[400],
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Info text
                  Text(
                    'Une photo aide vos clients à voir ce que vous proposez',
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
                  text: 'Oui, j\'ai une photo',
                  icon: Icons.add_a_photo,
                  onPressed: _handleYes,
                  isLoading: _isLoading,
                  isEnabled: !_isLoading,
                ),

                const SizedBox(height: 16),

                OnboardingSecondaryButton(
                  text: 'Non, j\'en ajouterai une plus tard',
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
