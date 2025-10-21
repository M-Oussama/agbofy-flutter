import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/RouterGenerator.dart';
import '../../core/services/OnboardingService.dart';
import '../../core/network_client/ApiProvider.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';
import '../../shared_components/onboarding/OnboardingScaffold.dart';

/// Data Preview Screen - Show all collected data before payment
class DataPreviewScreen extends StatefulWidget {
  const DataPreviewScreen({Key? key}) : super(key: key);

  @override
  State<DataPreviewScreen> createState() => _DataPreviewScreenState();
}

class _DataPreviewScreenState extends State<DataPreviewScreen> {
  final _onboardingService = OnboardingService();
  late final ApiProvider _apiProvider;
  bool _showRawJson = false;
  bool _isTesting = false;
  String? _testResult;
  bool _isCreatingShop = false;
  String? _createdShopId;
  
  @override
  void initState() {
    super.initState();
    try {
      _apiProvider = ApiProvider(withoutAuth: true);
      print('✅ ApiProvider initialized successfully');
    } catch (e) {
      print('❌ Error initializing ApiProvider: $e');
      rethrow;
    }
  }

  void _copyToClipboard() {
    final jsonData = _onboardingService.getSubmissionData();
    final prettyJson = const JsonEncoder.withIndent('  ').convert(jsonData);
    
    Clipboard.setData(ClipboardData(text: prettyJson));
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Données copiées dans le presse-papiers'),
        backgroundColor: Color(0xFF4CAF50),
      ),
    );
  }

  void _printToConsole() {
    final jsonData = _onboardingService.getSubmissionData();
    final prettyJson = const JsonEncoder.withIndent('  ').convert(jsonData);
    
    print('=== ONBOARDING DATA FOR API ===');
    print(prettyJson);
    print('=== END OF DATA ===');
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Données imprimées dans la console'),
        backgroundColor: Color(0xFF4CAF50),
      ),
    );
  }

  Future<void> _createShopAndNavigateToPayment() async {
    if (_isCreatingShop) return;
    
    if (!mounted) return;
    
    setState(() {
      _isCreatingShop = true;
    });

    try {
      print('🏪 Creating shop for payment...');
      
      // Validate data first
      if (!_onboardingService.validateForSubmission()) {
        final errors = _onboardingService.getValidationErrors();
        
        print('=== VALIDATION ERRORS ===');
        for (var error in errors) {
          print(error);
        }
        
        if (!mounted) return;
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Validation échouée:\n${errors.join('\n')}'),
            backgroundColor: Colors.orange,
            duration: const Duration(seconds: 5),
          ),
        );
        return;
      }

      // Get formatted data
      final payload = _onboardingService.getOnboardingCompletionData();
      
      print('🏪 Creating shop with payload...');

      // Call API
      final response = await _apiProvider.completeOnboarding(payload);

      print('Response Status Code: ${response.statusCode}');

      if (!mounted) return;

      if (response.statusCode == 200 && response.data != null) {
        final shopId = response.data['id'];
        final shopDomain = response.data['localDomain'];
        
        print('✅ Shop created successfully!');
        print('Shop ID: $shopId');
        print('Domain: $shopDomain');
        
        setState(() {
          _createdShopId = shopId;
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('✅ Boutique créée: $shopDomain\nNavigation vers le paiement...'),
              backgroundColor: const Color(0xFF4CAF50),
              duration: const Duration(seconds: 2),
            ),
          );
          
          // Wait a bit for user to see the message
          await Future.delayed(const Duration(seconds: 1));
          
          if (!mounted) return;
          
          // Navigate to payment with shopId
          Navigator.pushNamed(
            context,
            RouterGenerator.onboardingPaymentRoute,
            arguments: {'shopId': shopId},
          );
        }
      } else {
        throw Exception(response.statusMessage ?? 'Erreur lors de la création de la boutique');
      }
    } catch (e, stackTrace) {
      print('=== SHOP CREATION ERROR ===');
      print('Error: $e');
      print('StackTrace: $stackTrace');
      
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur: ${e.toString()}'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 5),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isCreatingShop = false);
      }
    }
  }

  Future<void> _testApiCall() async {
    // Prevent multiple simultaneous calls
    if (_isTesting) return;
    
    if (!mounted) return;
    
    setState(() {
      _isTesting = true;
      _testResult = null;
    });

    try {
      print('=== STARTING API TEST ===');
      
      // Validate data first and get detailed errors
      if (!_onboardingService.validateForSubmission()) {
        final errors = _onboardingService.getValidationErrors();
        
        print('=== VALIDATION ERRORS ===');
        for (var error in errors) {
          print(error);
        }
        print('=== END VALIDATION ERRORS ===');
        
        if (!mounted) return;
        
        setState(() {
          _testResult = 'Erreur ❌\n\nDonnées incomplètes:\n\n${errors.join('\n')}';
        });
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Validation échouée: ${errors.length} erreur(s)'),
              backgroundColor: Colors.orange,
              duration: const Duration(seconds: 3),
            ),
          );
        }
        return;
      }

      // Get formatted data
      final payload = _onboardingService.getOnboardingCompletionData();
      
      print('=== TESTING API CALL ===');
      print('Payload: ${const JsonEncoder.withIndent('  ').convert(payload)}');

      // Call API
      final response = await _apiProvider.completeOnboarding(payload);

      print('=== API RESPONSE ===');
      print('Response Status Code: ${response.statusCode}');
      print('Response Message: ${response.statusMessage}');
      print('Response Data: ${response.data}');
      print('=== END API RESPONSE ===');

      if (!mounted) return;

      if (response.statusCode == 200 && response.data != null) {
        final shopId = response.data['id'] ?? 'N/A';
        final shopDomain = response.data['localDomain'] ?? 'N/A';
        
        print('✅ SUCCESS: Shop created with ID: $shopId, Domain: $shopDomain');
        print('⚠️ NOTE: This is a TEST - NOT marking onboarding as complete');
        
        if (!mounted) return;
        
        setState(() {
          _testResult = 'Succès! 🎉\n\nShop ID: $shopId\nDomaine: $shopDomain\n\n⚠️ Ceci est un test.\nL\'onboarding n\'est PAS marqué comme terminé.';
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('✅ Test réussi!\nBoutique créée: $shopDomain\n\n⚠️ Onboarding non terminé (test uniquement)'),
              backgroundColor: const Color(0xFF4CAF50),
              duration: const Duration(seconds: 6),
            ),
          );
        }
        
        // DO NOT mark onboarding as complete - this is just a test!
        // DO NOT navigate away - stay on this screen
        print('✅ Staying on Data Preview Screen - No navigation');
      } else {
        final errorMsg = response.statusMessage ?? 'Erreur inconnue';
        print('❌ ERROR: ${response.statusCode} - $errorMsg');
        
        if (!mounted) return;
        
        // Special handling for 401 errors
        String detailedError = 'Erreur ❌\n\nCode: ${response.statusCode}\n$errorMsg';
        if (response.statusCode == 401) {
          detailedError = 'Erreur 401 - Non autorisé ❌\n\n'
              'Le serveur requiert une authentification.\n\n'
              'Solutions possibles:\n'
              '• Vérifier que l\'endpoint /onboarding/complete est public\n'
              '• Vérifier la configuration du backend\n'
              '• Contacter l\'équipe backend';
        } else if (response.statusCode == 403) {
          detailedError = 'Erreur 403 - Accès refusé ❌\n\n'
              'Vous n\'avez pas les permissions nécessaires.';
        } else if (response.statusCode == 404) {
          detailedError = 'Erreur 404 - Non trouvé ❌\n\n'
              'L\'endpoint /onboarding/complete n\'existe pas.\n'
              'Vérifier l\'URL du serveur.';
        } else if (response.statusCode == 500) {
          detailedError = 'Erreur 500 - Erreur serveur ❌\n\n'
              'Le serveur a rencontré une erreur.\n'
              'Vérifier les logs du backend.';
        }
        
        setState(() {
          _testResult = detailedError;
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Erreur ${response.statusCode}: $errorMsg'),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 5),
              action: SnackBarAction(
                label: 'Détails',
                textColor: Colors.white,
                onPressed: () {
                  // Details already shown in _testResult
                },
              ),
            ),
          );
        }
      }
    } catch (e, stackTrace) {
      print('=== EXCEPTION CAUGHT ===');
      print('Error: $e');
      print('StackTrace: $stackTrace');
      print('=== END EXCEPTION ===');
      
      if (!mounted) return;
      
      setState(() {
        _testResult = 'Erreur ❌\n\n${e.toString()}';
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur: ${e.toString()}'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    } finally {
      print('=== API TEST COMPLETED ===');
      if (mounted) {
        setState(() => _isTesting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = _onboardingService.data;
    final jsonData = _onboardingService.getSubmissionData();

    return WillPopScope(
      onWillPop: () async {
        // Allow back navigation
        print('📱 Back button pressed - allowing navigation');
        return true;
      },
      child: OnboardingScaffold(
        currentStep: 20,
        title: 'Aperçu des données',
        subtitle: 'Vérifiez vos informations avant de continuer',
        child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  // Toggle view button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _showRawJson ? 'JSON Brut' : 'Vue Formatée',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: _printToConsole,
                            icon: const Icon(Icons.print),
                            tooltip: 'Imprimer dans la console',
                          ),
                          IconButton(
                            onPressed: _copyToClipboard,
                            icon: const Icon(Icons.copy),
                            tooltip: 'Copier',
                          ),
                          Switch(
                            value: _showRawJson,
                            onChanged: (value) {
                              setState(() => _showRawJson = value);
                            },
                            activeColor: const Color(0xFF4CAF50),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Test API Button
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.orange[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.orange[200]!),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Icon(Icons.science, color: Colors.orange[700]),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Mode Test - Envoyer au serveur',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange[900],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton.icon(
                          onPressed: _isTesting ? null : _testApiCall,
                          icon: _isTesting
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.send),
                          label: Text(_isTesting ? 'Envoi en cours...' : 'Tester l\'API'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange[700],
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                            minimumSize: const Size(double.infinity, 48),
                          ),
                        ),
                        if (_testResult != null) ...[
                          const SizedBox(height: 12),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: _testResult!.contains('Succès')
                                  ? Colors.green[50]
                                  : Colors.red[50],
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: _testResult!.contains('Succès')
                                    ? Colors.green[200]!
                                    : Colors.red[200]!,
                              ),
                            ),
                            child: Text(
                              _testResult!,
                              style: TextStyle(
                                fontSize: 14,
                                color: _testResult!.contains('Succès')
                                    ? Colors.green[900]
                                    : Colors.red[900],
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  if (_showRawJson)
                    _buildRawJsonView(jsonData)
                  else
                    _buildFormattedView(data),

                  const SizedBox(height: 24),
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
                  text: _isCreatingShop 
                      ? 'Création de la boutique...' 
                      : 'Créer la boutique et payer',
                  icon: _isCreatingShop ? Icons.hourglass_empty : Icons.store,
                  onPressed: _createShopAndNavigateToPayment,
                  isLoading: _isCreatingShop,
                  isEnabled: !_isCreatingShop && !_isTesting,
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'Retour pour modifier',
                    style: TextStyle(
                      color: Color(0xFF4CAF50),
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildRawJsonView(Map<String, dynamic> jsonData) {
    final prettyJson = const JsonEncoder.withIndent('  ').convert(jsonData);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[700]!),
      ),
      child: SelectableText(
        prettyJson,
        style: const TextStyle(
          fontFamily: 'monospace',
          fontSize: 12,
          color: Colors.greenAccent,
          height: 1.5,
        ),
      ),
    );
  }

  Widget _buildFormattedView(data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // User Authentication
        _buildSection(
          'Authentification',
          Icons.phone_android,
          [
            _buildDataRow('Téléphone', data.phoneNumber ?? '-'),
            _buildDataRow('Code PIN', data.pinCode != null ? '****' : '-'),
          ],
        ),

        const SizedBox(height: 16),

        // Business Information
        _buildSection(
          'Informations Business',
          Icons.business,
          [
            _buildDataRow('Secteur', data.businessSector ?? '-'),
            _buildDataRow('Type', data.businessType ?? '-'),
          ],
        ),

        const SizedBox(height: 16),

        // Shop Information
        _buildSection(
          'Informations Boutique',
          Icons.store,
          [
            _buildDataRow('A un logo', data.hasShopLogo ? 'Oui' : 'Non'),
            if (data.hasShopLogo) ...[
              _buildDataRow('Chemin logo', data.shopLogoPath ?? '-'),
              _buildDataRow('URL logo', data.shopLogoUrl ?? '-'),
            ],
            _buildDataRow('Nom', data.shopName ?? '-'),
            _buildDataRow('Description', data.shopDescription ?? '-'),
            _buildDataRow('Adresse', data.shopAddress ?? '-'),
            if (data.shopLatitude != null && data.shopLongitude != null)
              _buildDataRow(
                'Coordonnées',
                '${data.shopLatitude}, ${data.shopLongitude}',
              ),
            _buildDataRow('Téléphone', data.shopPhone ?? '-'),
          ],
        ),

        const SizedBox(height: 16),

        // Products/Services
        _buildSection(
          'Produits/Services (${data.products.length})',
          Icons.inventory,
          data.products.isEmpty
              ? [
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'Aucun produit ajouté',
                      style: TextStyle(
                        fontStyle: FontStyle.italic,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ]
              : List<Widget>.from(
                  data.products
                      .asMap()
                      .entries
                      .map((entry) => _buildProductCard(entry.key + 1, entry.value)),
                ),
        ),

        const SizedBox(height: 16),

        // Payment Information
        _buildSection(
          'Informations de Paiement',
          Icons.payment,
          [
            _buildDataRow('Forfait', data.planName ?? '-'),
            _buildDataRow(
              'Prix',
              data.planPrice != null
                  ? '${data.planPrice!.toStringAsFixed(0)} FCFA'
                  : '-',
            ),
            _buildDataRow('Mode de paiement', data.paymentMethod ?? '-'),
            _buildDataRow(
              'Paiement complété',
              data.hasCompletedPayment ? 'Oui' : 'Non',
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Progress
        _buildSection(
          'Progression',
          Icons.timeline,
          [
            _buildDataRow('Étape actuelle', '${data.currentStep}/22'),
            _buildDataRow(
              'Progression',
              '${((data.currentStep / 22) * 100).toStringAsFixed(0)}%',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSection(String title, IconData icon, List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFF4CAF50), size: 24),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          ...children,
        ],
      ),
    );
  }

  Widget _buildDataRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(int index, product) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Produit #$index',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4CAF50),
            ),
          ),
          const SizedBox(height: 8),
          _buildDataRow('A une image', product.hasProductImage ? 'Oui' : 'Non'),
          if (product.hasProductImage) ...[
            _buildDataRow('Chemin image', product.productImagePath ?? '-'),
            _buildDataRow('URL image', product.productImageUrl ?? '-'),
          ],
          _buildDataRow('Nom', product.productName ?? '-'),
          _buildDataRow('Description', product.productDescription ?? '-'),
          _buildDataRow(
            'Prix',
            product.productPrice != null
                ? '${product.productPrice!.toStringAsFixed(0)} FCFA'
                : '-',
          ),
          _buildDataRow(
            'Catégories',
            product.productCategories.isEmpty
                ? '-'
                : product.productCategories.join(', '),
          ),
        ],
      ),
    );
  }
}
