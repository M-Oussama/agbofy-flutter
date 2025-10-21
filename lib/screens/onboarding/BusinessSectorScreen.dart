import 'package:flutter/material.dart';
import '../../core/RouterGenerator.dart';
import '../../core/services/OnboardingService.dart';
import '../../models/onboarding/OnboardingData.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';
import '../../shared_components/onboarding/OnboardingScaffold.dart';

/// Step 4: Business Sector Selection - Select business sector/industry
class BusinessSectorScreen extends StatefulWidget {
  const BusinessSectorScreen({Key? key}) : super(key: key);

  @override
  State<BusinessSectorScreen> createState() => _BusinessSectorScreenState();
}

class _BusinessSectorScreenState extends State<BusinessSectorScreen> {
  final _onboardingService = OnboardingService();
  String? _selectedSector;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Pre-select if data exists
    _selectedSector = _onboardingService.data.businessSector;
  }

  Future<void> _continue() async {
    if (_selectedSector == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez sélectionner un secteur d\'activité'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await _onboardingService.setBusinessSector(_selectedSector!);
      await _onboardingService.setCurrentStep(4);

      if (!mounted) return;

      Navigator.pushNamed(
        context,
        RouterGenerator.onboardingBusinessTypeRoute,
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
      currentStep: 4,
      title: 'Votre secteur d\'activité',
      subtitle: 'Sélectionnez le secteur qui correspond à votre activité',
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.1,
                    ),
                    itemCount: BusinessSectors.sectors.length,
                    itemBuilder: (context, index) {
                      final sector = BusinessSectors.sectors[index];
                      final isSelected =
                          _selectedSector == sector['name'];

                      return _buildSectorCard(
                        name: sector['name']!,
                        icon: sector['icon']!,
                        isSelected: isSelected,
                        onTap: () {
                          setState(() {
                            _selectedSector = sector['name'];
                          });
                        },
                      );
                    },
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
              isEnabled: _selectedSector != null && !_isLoading,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectorCard({
    required String name,
    required String icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF4CAF50).withOpacity(0.1)
              : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF4CAF50)
                : Colors.grey[300]!,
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
              : [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon/Emoji
            Text(
              icon,
              style: const TextStyle(fontSize: 40),
            ),

            const SizedBox(height: 12),

            // Name
            Text(
              name,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? const Color(0xFF4CAF50)
                    : Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),

            // Checkmark
            if (isSelected) ...[
              const SizedBox(height: 8),
              Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                  color: Color(0xFF4CAF50),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
