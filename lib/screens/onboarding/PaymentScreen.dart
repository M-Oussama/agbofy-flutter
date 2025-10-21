import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/RouterGenerator.dart';
import '../../core/services/OnboardingService.dart';
import '../../core/services/DeepLinkService.dart';
import '../../core/network_client/ApiProvider.dart';
import '../../models/onboarding/OnboardingData.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';
import '../../shared_components/onboarding/OnboardingScaffold.dart';

/// Step 21: Payment - Wave payment integration
class PaymentScreen extends StatefulWidget {
  final String? shopId; // Shop ID from onboarding completion
  
  const PaymentScreen({Key? key, this.shopId}) : super(key: key);

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _onboardingService = OnboardingService();
  final _apiProvider = ApiProvider(withoutAuth: true);
  final _deepLinkService = DeepLinkService();
  String? _selectedMethod = 'Wave'; // Auto-select Wave
  bool _isLoading = false;
  String? _paymentId;
  String? _wavePaymentUrl;
  String? _shopId;

  @override
  void initState() {
    super.initState();
    _shopId = widget.shopId;
    print('💳 Payment Screen initialized with shopId: $_shopId');
  }

  Future<void> _processPayment() async {
    if (_shopId == null || _shopId!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Erreur: Shop ID manquant. Veuillez créer la boutique d\'abord.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      print('💳 Starting Wave payment process...');
      
      // 1. Initiate payment
      final planName = _onboardingService.data.planName ?? 'Basic';
      final planPrice = _onboardingService.data.planPrice ?? 5000.0;
      final phoneNumber = _onboardingService.data.phoneNumber ?? '';
      
      // Create callback URL - backend will redirect here after successful payment
      final String callbackUrl = "http://api.agbofy.com/payment/callback";
      
      final initiatePayload = {
        'shopId': _shopId,
        'planName': planName,
        'amount': 1,
        'phoneNumber': phoneNumber,
        'callbackUrl': callbackUrl,  // Backend redirects here after payment
      };
      
      print('🔗 Payment callback URL: $callbackUrl');
      
      print('💳 Initiating payment with payload: $initiatePayload');
      
      final response = await _apiProvider.initiatePayment(initiatePayload);
      
      if (response.statusCode == 200 && response.data != null) {
        _paymentId = response.data['paymentId'];
        _wavePaymentUrl = response.data['wavePaymentUrl'];
        
        // Set payment context in DeepLinkService
        _deepLinkService.setPaymentContext(_shopId!, planName);
        
        print('✅ Payment initiated successfully');
        print('PaymentId: $_paymentId');
        print('Wave URL: $_wavePaymentUrl');
        print('🔗 Callback URL: $callbackUrl');
        print('Full response data: ${response.data}');
        
        if (_wavePaymentUrl != null && _wavePaymentUrl!.isNotEmpty) {
          // Validate Wave URL format
          if (!_wavePaymentUrl!.startsWith('http')) {
            print('⚠️ Invalid Wave URL format: $_wavePaymentUrl');
            throw Exception('URL Wave invalide. Format attendu: https://...');
          }
          
          // Show info dialog before opening Wave
          if (!mounted) return;
          
          final shouldProceed = await showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('💙 Paiement Wave'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Vous allez être redirigé vers Wave pour compléter le paiement.'),
                  const SizedBox(height: 16),
                  const Text('URL de paiement:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  const SizedBox(height: 8),
                  SelectableText(
                    _wavePaymentUrl ?? '',
                    style: const TextStyle(fontSize: 11, color: Colors.blue),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.orange[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.orange[200]!),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.warning_amber, color: Colors.orange[700], size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Si vous voyez une erreur XML, contactez l\'équipe backend.',
                            style: TextStyle(fontSize: 12, color: Colors.orange[900]),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Annuler'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context, true),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4CAF50),
                  ),
                  child: const Text('Continuer'),
                ),
              ],
            ),
          );
          
          if (shouldProceed != true) {
            print('❌ User cancelled Wave payment');
            return;
          }
          
          // 2. Open Wave payment URL
          await _openWavePayment();
          
          // 3. Show info dialog about automatic callback
          if (!mounted) return;
          await _showPaymentInfoDialog();
        } else {
          throw Exception('Wave payment URL not received from backend');
        }
      } else {
        // Handle error response
        String errorMessage = response.statusMessage ?? 'Erreur lors de l\'initiation du paiement';
        
        // Check for specific error about plan not found
        if (response.statusCode == 400 || response.statusCode == 443) {
          if (response.data != null && response.data is Map) {
            final statusMessage = response.data['statusMessage'];
            if (statusMessage != null && statusMessage.toString().contains('Plan not found')) {
              errorMessage = 'Plan "$planName" non trouvé dans le backend.\n\n'
                  'Solutions:\n'
                  '• Vérifier que le plan existe dans la base de données\n'
                  '• Contacter l\'équipe backend\n'
                  '• Plans disponibles: Basic, Pro, Premium';
            } else {
              errorMessage = statusMessage ?? errorMessage;
            }
          }
        }
        
        throw Exception(errorMessage);
      }
    } catch (e) {
      print('❌ Payment error: $e');
      
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur de paiement: ${e.toString()}'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 5),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
  
  Future<void> _openWavePayment() async {
    if (_wavePaymentUrl == null) return;
    
    try {
      print('🌊 Opening Wave payment URL: $_wavePaymentUrl');
      
      final uri = Uri.parse(_wavePaymentUrl!);
      
      // Try to launch the URL
      final canLaunch = await canLaunchUrl(uri);
      print('Can launch URL: $canLaunch');
      
      if (canLaunch) {
        // Use externalApplication mode to open in Wave app or browser
        final launched = await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
        
        if (launched) {
          print('✅ Wave payment URL opened successfully');
          
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('🌊 Ouverture de Wave...\nComplétez le paiement et revenez à l\'app'),
                backgroundColor: Color(0xFF4CAF50),
                duration: Duration(seconds: 3),
              ),
            );
          }
        } else {
          throw Exception('Échec du lancement de l\'URL Wave');
        }
      } else {
        // If can't launch, try alternative method
        print('⚠️ Cannot launch URL directly, trying alternative...');
        
        // Try with platformDefault mode as fallback
        final launched = await launchUrl(
          uri,
          mode: LaunchMode.platformDefault,
        );
        
        if (launched) {
          print('✅ Wave URL opened with platform default');
        } else {
          throw Exception('Impossible d\'ouvrir l\'URL Wave');
        }
      }
    } catch (e) {
      print('❌ Error opening Wave URL: $e');
      
      if (mounted) {
        // Show error with the URL so user can copy it
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Erreur d\'ouverture'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Impossible d\'ouvrir Wave automatiquement.'),
                const SizedBox(height: 16),
                const Text('URL de paiement:', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                SelectableText(
                  _wavePaymentUrl ?? '',
                  style: const TextStyle(fontSize: 12, color: Colors.blue),
                ),
                const SizedBox(height: 16),
                const Text('Copiez cette URL et ouvrez-la dans votre navigateur.'),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Fermer'),
              ),
            ],
          ),
        );
      }
    }
  }
  
  Future<void> _showPaymentInfoDialog() async {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(Icons.info_outline, color: Colors.blue[700], size: 24),
              const SizedBox(width: 8),
              const Text('Paiement en cours'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Votre paiement Wave est en cours de traitement.',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue[200]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.check_circle_outline, color: Colors.blue[700], size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'Processus automatique',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[900],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '• Complétez le paiement sur Wave\n'
                      '• L\'app détectera automatiquement le résultat\n'
                      '• Vous serez redirigé vers votre boutique',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.blue[800],
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.orange[200]!),
                ),
                child: Row(
                  children: [
                    Icon(Icons.timer, color: Colors.orange[700], size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Gardez l\'app ouverte pendant le paiement',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.orange[900],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Compris'),
            ),
          ],
        );
      },
    );
  }
  
  // Note: Payment acceptance/rejection is now handled automatically 
  // by the DeepLinkService when the callback URLs are triggered

  @override
  Widget build(BuildContext context) {
    final planName = _onboardingService.data.planName ?? 'Basic';
    final planPrice = _onboardingService.data.planPrice ?? 0;

    return OnboardingScaffold(
      currentStep: 21,
      title: 'Paiement',
      subtitle: 'Choisissez votre mode de paiement',
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  // Order summary
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Récapitulatif',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[800],
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildSummaryRow('Forfait', planName),
                        const SizedBox(height: 8),
                        _buildSummaryRow(
                          'Boutique',
                          _onboardingService.data.shopName ?? 'Ma Boutique',
                        ),
                        const SizedBox(height: 8),
                        _buildSummaryRow(
                          'Produits',
                          '${_onboardingService.data.products.length} ${_onboardingService.getProductTerm()}${_onboardingService.data.products.length > 1 ? 's' : ''}',
                        ),
                        const Divider(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            Text(
                              '${planPrice.toStringAsFixed(0)} FCFA',
                              style: const TextStyle(
                                fontSize: 24,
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

                  // Payment methods
                  Text(
                    'Mode de paiement',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[800],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Wave payment card (always selected)
                  _buildPaymentMethodCard(
                    name: 'Wave',
                    icon: '💙',
                    isSelected: true,
                    onTap: () {}, // No action needed, always selected
                  ),

                  const SizedBox(height: 16),

                  // Payment process info
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(12),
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
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Comment ça marche?',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue[900],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '1. Cliquez sur "Payer avec Wave"\n'
                          '2. Vous serez redirigé vers Wave\n'
                          '3. Complétez le paiement sur Wave\n'
                          '4. Revenez et confirmez le paiement',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.blue[800],
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Security info
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.green[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.green[100]!,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.lock_outline,
                          color: Colors.green[700],
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Paiement 100% sécurisé et crypté',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.green[900],
                              fontWeight: FontWeight.w500,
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
              text: _isLoading 
                  ? 'Traitement...' 
                  : 'Payer ${planPrice.toStringAsFixed(0)} FCFA avec Wave',
              icon: Icons.payment,
              onPressed: _processPayment,
              isLoading: _isLoading,
              isEnabled: !_isLoading && _shopId != null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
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

  Widget _buildPaymentMethodCard({
    required String name,
    required String icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF4CAF50).withOpacity(0.1)
              : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFF4CAF50) : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF4CAF50).withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            // Icon
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF4CAF50)
                    : Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  icon,
                  style: const TextStyle(fontSize: 24),
                ),
              ),
            ),

            const SizedBox(width: 16),

            // Name
            Expanded(
              child: Text(
                name,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isSelected
                      ? const Color(0xFF4CAF50)
                      : Colors.black87,
                ),
              ),
            ),

            // Checkmark
            if (isSelected)
              Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(
                  color: Color(0xFF4CAF50),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 18,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
