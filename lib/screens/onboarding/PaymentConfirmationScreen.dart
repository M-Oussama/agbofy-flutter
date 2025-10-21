import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../core/RouterGenerator.dart';
import '../../core/services/OnboardingService.dart';
import '../../core/network_client/ApiProvider.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';

/// Step 22: Payment Confirmation - Confirm successful payment and onboarding completion
class PaymentConfirmationScreen extends StatefulWidget {
  const PaymentConfirmationScreen({Key? key}) : super(key: key);

  @override
  State<PaymentConfirmationScreen> createState() =>
      _PaymentConfirmationScreenState();
}

class _PaymentConfirmationScreenState extends State<PaymentConfirmationScreen> {
  final _onboardingService = OnboardingService();
  final _apiProvider = ApiProvider(withoutAuth: true);
  bool _isLoading = false;
  bool _isSubmitted = false;
  String? _shopId;
  String? _shopDomain;

  @override
  void initState() {
    super.initState();
    _submitOnboardingData();
  }

  Future<void> _submitOnboardingData() async {
    try {
      // Validate data with detailed errors
      if (!_onboardingService.validateForSubmission()) {
        final errors = _onboardingService.getValidationErrors();
        
        print('=== VALIDATION ERRORS ===');
        for (var error in errors) {
          print(error);
        }
        print('=== END VALIDATION ERRORS ===');
        
        throw Exception('Données incomplètes:\n\n${errors.join('\n')}');
      }

      // Get formatted data for API
      final payload = _onboardingService.getOnboardingCompletionData();

      // Submit to onboarding completion API
      final response = await _apiProvider.completeOnboarding(payload);

      if (response.statusCode == 200 && response.data != null) {
        // Extract shop information from response
        final shopData = response.data;
        _shopId = shopData['id'];
        _shopDomain = shopData['localDomain'];

        // Mark onboarding as complete
        await _onboardingService.setCurrentStep(22);
        
        setState(() => _isSubmitted = true);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Boutique créée avec succès! 🎉'),
              backgroundColor: Color(0xFF4CAF50),
              duration: Duration(seconds: 3),
            ),
          );
        }
      } else {
        throw Exception(response.statusMessage ?? 'Erreur lors de la création de la boutique');
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur: ${e.toString()}'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 5),
        ),
      );
      
      // Allow retry
      setState(() => _isSubmitted = false);
    }
  }

  Future<void> _finish() async {
    setState(() => _isLoading = true);

    try {
      // Mark onboarding as completed (persisted flag)
      await _onboardingService.markOnboardingCompleted();

      if (!mounted) return;

      // Navigate to home
      Navigator.pushNamedAndRemoveUntil(
        context,
        RouterGenerator.homeRoute,
        (route) => false,
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = _onboardingService.data;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 40),

                      // Success animation or loading
                      if (!_isSubmitted)
                        const SizedBox(
                          width: 200,
                          height: 200,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: Color(0xFF4CAF50),
                              strokeWidth: 3,
                            ),
                          ),
                        )
                      else
                        SizedBox(
                          width: 200,
                          height: 200,
                          child: Lottie.asset(
                            'assets/animations/check.zip',
                            repeat: false,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 200,
                                height: 200,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF4CAF50).withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.check_circle,
                                  size: 100,
                                  color: Color(0xFF4CAF50),
                                ),
                              );
                            },
                          ),
                        ),

                      const SizedBox(height: 32),

                      // Success title
                      Text(
                        _isSubmitted ? 'Félicitations ! 🎉' : 'Création en cours...',
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 16),

                      // Success message
                      Text(
                        _isSubmitted
                            ? 'Votre boutique a été créée avec succès'
                            : 'Veuillez patienter pendant la création de votre boutique',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 40),

                      // Shop domain info (if created)
                      if (_isSubmitted && _shopDomain != null)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          margin: const EdgeInsets.only(bottom: 24),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF4CAF50), Color(0xFF45A049)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(16),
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
                                Icons.store,
                                size: 40,
                                color: Colors.white,
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'Votre domaine boutique',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white70,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _shopDomain!,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),

                      // Order summary card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.grey[300]!),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.receipt_long,
                                  color: Colors.grey[700],
                                  size: 24,
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  'Récapitulatif',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey[800],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            _buildInfoRow(
                              'Boutique',
                              data.shopName ?? 'Ma Boutique',
                            ),
                            const SizedBox(height: 12),
                            _buildInfoRow(
                              'Secteur',
                              data.businessSector ?? '-',
                            ),
                            const SizedBox(height: 12),
                            _buildInfoRow(
                              'Type',
                              data.businessType ?? '-',
                            ),
                            const SizedBox(height: 12),
                            _buildInfoRow(
                              'Produits/Services',
                              '${data.products.length}',
                            ),
                            const SizedBox(height: 12),
                            _buildInfoRow(
                              'Forfait',
                              data.planName ?? '-',
                            ),
                            const Divider(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Montant payé',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                Text(
                                  '${data.planPrice?.toStringAsFixed(0) ?? '0'} FCFA',
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF4CAF50),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Next steps info (only show when submitted)
                      if (_isSubmitted)
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Colors.blue[100]!,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.info_outline,
                                    color: Colors.blue[700],
                                    size: 24,
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    'Prochaines étapes',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue[900],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              _buildNextStep(
                                '1. Votre boutique est maintenant active',
                              ),
                              _buildNextStep(
                                '2. Vous pouvez commencer à gérer vos produits',
                              ),
                              _buildNextStep(
                                '3. Partagez votre domaine avec vos clients',
                              ),
                              _buildNextStep(
                                '4. Suivez vos commandes en temps réel',
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              // Bottom button
              const SizedBox(height: 24),
              OnboardingButton(
                text: 'Terminer',
                icon: Icons.home,
                onPressed: _finish,
                isLoading: _isLoading,
                isEnabled: _isSubmitted && !_isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildNextStep(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle,
            size: 18,
            color: Colors.blue[700],
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14,
                color: Colors.blue[900],
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
