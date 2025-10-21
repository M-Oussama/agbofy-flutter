import 'package:flutter/material.dart';
import '../../core/RouterGenerator.dart';
import '../../core/services/OnboardingService.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';
import '../../shared_components/onboarding/OnboardingScaffold.dart';

/// Step 20: Development Timeline - Show app development timeline
class DevelopmentPlanScreen extends StatefulWidget {
  const DevelopmentPlanScreen({Key? key}) : super(key: key);

  @override
  State<DevelopmentPlanScreen> createState() => _DevelopmentPlanScreenState();
}

class _DevelopmentPlanScreenState extends State<DevelopmentPlanScreen> {
  final _onboardingService = OnboardingService();
  bool _isLoading = false;

  final List<Map<String, dynamic>> _timeline = [
    {
      'title': 'Validation du paiement',
      'duration': 'Immédiat',
      'icon': Icons.payment,
    },
    {
      'title': 'Configuration de la boutique',
      'duration': '1-2 jours',
      'icon': Icons.settings,
    },
    {
      'title': 'Développement de l\'application',
      'duration': '3-5 jours',
      'icon': Icons.code,
    },
    {
      'title': 'Tests et optimisation',
      'duration': '1-2 jours',
      'icon': Icons.bug_report,
    },
    {
      'title': 'Déploiement',
      'duration': '1 jour',
      'icon': Icons.cloud_upload,
    },
    {
      'title': 'Livraison finale',
      'duration': '7-10 jours au total',
      'icon': Icons.check_circle,
    },
  ];

  Future<void> _continue() async {
    setState(() => _isLoading = true);

    try {
      await _onboardingService.setCurrentStep(20);

      if (!mounted) return;

      // Navigate to data preview screen before payment
      Navigator.pushNamed(
        context,
        RouterGenerator.onboardingDataPreviewRoute,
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
      currentStep: 20,
      title: 'Plan de développement',
      subtitle: 'Voici les étapes de création de votre application',
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  // Timeline
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _timeline.length,
                    itemBuilder: (context, index) {
                      final item = _timeline[index];
                      final isLast = index == _timeline.length - 1;
                      return _buildTimelineItem(
                        title: item['title'],
                        duration: item['duration'],
                        icon: item['icon'],
                        isLast: isLast,
                      );
                    },
                  ),

                  const SizedBox(height: 24),

                  // Summary card
                  Container(
                    padding: const EdgeInsets.all(20),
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
                          Icons.rocket_launch,
                          size: 50,
                          color: Colors.white,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Votre boutique sera prête dans',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          '7 à 10 jours',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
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
                            'Vous recevrez des notifications à chaque étape du développement',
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
              text: 'Continuer vers le paiement',
              icon: Icons.arrow_forward,
              onPressed: _continue,
              isLoading: _isLoading,
              isEnabled: !_isLoading,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineItem({
    required String title,
    required String duration,
    required IconData icon,
    required bool isLast,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline indicator
        Column(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF4CAF50).withOpacity(0.1),
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF4CAF50),
                  width: 2,
                ),
              ),
              child: Icon(
                icon,
                color: const Color(0xFF4CAF50),
                size: 24,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 50,
                color: Colors.grey[300],
              ),
          ],
        ),

        const SizedBox(width: 16),

        // Content
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  duration,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
