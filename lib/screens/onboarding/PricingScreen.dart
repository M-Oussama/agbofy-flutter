import 'package:flutter/material.dart';
import '../../core/RouterGenerator.dart';
import '../../core/services/OnboardingService.dart';
import '../../models/onboarding/OnboardingData.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';
import '../../shared_components/onboarding/OnboardingScaffold.dart';

/// Step 19: Pricing Plans - Select subscription plan
class PricingScreen extends StatefulWidget {
  const PricingScreen({Key? key}) : super(key: key);

  @override
  State<PricingScreen> createState() => _PricingScreenState();
}

class _PricingScreenState extends State<PricingScreen> {
  final _onboardingService = OnboardingService();
  PricingPlan? _selectedPlan;
  bool _isLoading = false;
  final List<PricingPlan> _plans = PricingPlan.getPlans();

  @override
  void initState() {
    super.initState();
    // Pre-select if data exists
    if (_onboardingService.data.planName != null) {
      _selectedPlan = _plans.firstWhere(
        (plan) => plan.name == _onboardingService.data.planName,
        orElse: () => _plans[1], // Default to Pro
      );
    }
  }

  Future<void> _continue() async {
    if (_selectedPlan == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez sélectionner un forfait'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await _onboardingService.setPricingPlan(
        _selectedPlan!.name,
        _selectedPlan!.price,
      );
      await _onboardingService.setCurrentStep(19);

      if (!mounted) return;

      Navigator.pushNamed(
        context,
        RouterGenerator.onboardingDevelopmentPlanRoute,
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
      currentStep: 19,
      title: 'Choisissez votre forfait',
      subtitle: 'Sélectionnez le plan qui correspond à vos besoins',
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  ..._plans.map((plan) {
                    final isSelected = _selectedPlan == plan;
                    return _buildPlanCard(plan, isSelected);
                  }).toList(),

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
                            'Vous pourrez changer de forfait à tout moment après la création',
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
              isEnabled: _selectedPlan != null && !_isLoading,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard(PricingPlan plan, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() => _selectedPlan = plan);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF4CAF50).withOpacity(0.1)
              : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF4CAF50)
                : plan.isPopular
                    ? Colors.orange
                    : Colors.grey[300]!,
            width: isSelected ? 2 : plan.isPopular ? 2 : 1,
          ),
          boxShadow: isSelected || plan.isPopular
              ? [
                  BoxShadow(
                    color: (isSelected
                            ? const Color(0xFF4CAF50)
                            : Colors.orange)
                        .withOpacity(0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          plan.name,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: isSelected
                                ? const Color(0xFF4CAF50)
                                : Colors.black87,
                          ),
                        ),
                        if (plan.isPopular) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              'POPULAIRE',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${plan.price.toStringAsFixed(0)}',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: isSelected
                                ? const Color(0xFF4CAF50)
                                : Colors.black87,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            'FCFA/mois',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                if (isSelected)
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Color(0xFF4CAF50),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
              ],
            ),

            const SizedBox(height: 20),

            // Features
            ...plan.features.map((feature) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      size: 20,
                      color: isSelected
                          ? const Color(0xFF4CAF50)
                          : Colors.grey[600],
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        feature,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[800],
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
