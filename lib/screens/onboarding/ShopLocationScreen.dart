import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../core/RouterGenerator.dart';
import '../../core/services/OnboardingService.dart';
import '../../core/utils/ValidationUtils.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';
import '../../shared_components/onboarding/OnboardingScaffold.dart';
import '../../shared_components/onboarding/OnboardingTextField.dart';

/// Step 9: Shop Location/Address - Collect shop physical address
class ShopLocationScreen extends StatefulWidget {
  const ShopLocationScreen({Key? key}) : super(key: key);

  @override
  State<ShopLocationScreen> createState() => _ShopLocationScreenState();
}

class _ShopLocationScreenState extends State<ShopLocationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _addressController = TextEditingController();
  final _onboardingService = OnboardingService();
  bool _isLoading = false;
  double? _latitude;
  double? _longitude;

  @override
  void initState() {
    super.initState();
    // Set default location to Ivory Coast (Abidjan)
    _latitude = 5.3600; // Abidjan, Ivory Coast
    _longitude = -4.0083;
    _addressController.text = 'Abidjan, Côte d\'Ivoire';
    
    // Pre-fill if data exists (override defaults)
    if (_onboardingService.data.shopAddress != null) {
      _addressController.text = _onboardingService.data.shopAddress!;
    }
    if (_onboardingService.data.shopLatitude != null) {
      _latitude = _onboardingService.data.shopLatitude;
    }
    if (_onboardingService.data.shopLongitude != null) {
      _longitude = _onboardingService.data.shopLongitude;
    }
  }

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
    try {
      // TODO: Implement location picker
      // For now, simulate location selection
      await Future.delayed(const Duration(milliseconds: 500));

      setState(() {
        _latitude = 5.3600; // Abidjan, Ivory Coast
        _longitude = -4.0083;
        _addressController.text = 'Abidjan, Côte d\'Ivoire';
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Position récupérée avec succès'),
          backgroundColor: Color(0xFF4CAF50),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _continue() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);

    try {
      await _onboardingService.setShopLocation(
        _addressController.text.trim(),
        latitude: _latitude,
        longitude: _longitude,
      );
      await _onboardingService.setCurrentStep(9);

      if (!mounted) return;

      Navigator.pushNamed(
        context,
        RouterGenerator.onboardingShopPhoneRoute,
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _skip() async {
    setState(() => _isLoading = true);

    try {
      await _onboardingService.setShopLocation('');
      await _onboardingService.setCurrentStep(9);

      if (!mounted) return;

      Navigator.pushNamed(
        context,
        RouterGenerator.onboardingShopPhoneRoute,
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
      currentStep: 9,
      title: 'Localisation',
      subtitle: 'Où se trouve votre boutique ? (Optionnel)',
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
                      label: 'Adresse',
                      hint: 'Ex: Rue du Commerce, Lomé',
                      controller: _addressController,
                      validator: (value) =>
                          ValidationUtils.validateAddress(value, required: false),
                      maxLength: 200,
                      prefixIcon: const Icon(Icons.location_on),
                    ),

                    const SizedBox(height: 16),

                    // Get current location button
                    OutlinedButton.icon(
                      onPressed: _getCurrentLocation,
                      icon: const Icon(Icons.my_location),
                      label: const Text('Utiliser ma position actuelle'),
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: Colors.blue[700],
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'L\'adresse aide vos clients à vous trouver facilement. '
                              'Vous pourrez la modifier plus tard.',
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

                    if (_latitude != null && _longitude != null) ...[
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green[50],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: Colors.green[700],
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Position GPS enregistrée',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.green[900],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Map preview
                      Container(
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey[300]!),
                        ),
                        clipBehavior: Clip.hardEdge,
                        child: FlutterMap(
                          options: MapOptions(
                            initialCenter: LatLng(_latitude!, _longitude!),
                            initialZoom: 15.0,
                          ),
                          children: [
                            TileLayer(
                              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                              userAgentPackageName: 'com.agbofy.app',
                            ),
                            MarkerLayer(
                              markers: [
                                Marker(
                                  point: LatLng(_latitude!, _longitude!),
                                  width: 40,
                                  height: 40,
                                  child: const Icon(
                                    Icons.location_on,
                                    color: Color(0xFF4CAF50),
                                    size: 40,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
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
                    text: 'Continuer',
                    onPressed: _continue,
                    isLoading: _isLoading,
                    isEnabled: !_isLoading,
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: _isLoading ? null : _skip,
                    child: Text(
                      'Passer cette étape',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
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
}
