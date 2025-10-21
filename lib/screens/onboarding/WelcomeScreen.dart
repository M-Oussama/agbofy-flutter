import 'package:flutter/material.dart';
import '../../core/RouterGenerator.dart';
import '../../shared_components/onboarding/OnboardingButton.dart';

/// Step 1: Welcome Screen - Introduction and branding
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const Spacer(),

              // Logo
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: const Color(0xFF4CAF50),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF4CAF50).withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.storefront_rounded,
                  size: 60,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 40),

              // Welcome title
              const Text(
                'Bienvenue sur Agbofy',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 16),

              // Subtitle
              Text(
                'Créez votre boutique en ligne en quelques minutes',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 48),

              // Features list
              _buildFeature(
                icon: Icons.shopping_bag_outlined,
                title: 'Vendez vos produits',
                description: 'Créez votre catalogue facilement',
              ),

              const SizedBox(height: 20),

              _buildFeature(
                icon: Icons.phone_android_outlined,
                title: 'Application mobile',
                description: 'Votre boutique sur tous les appareils',
              ),

              const SizedBox(height: 20),

              _buildFeature(
                icon: Icons.trending_up_outlined,
                title: 'Développez votre activité',
                description: 'Atteignez plus de clients',
              ),

              const Spacer(),

              // Get Started button
              OnboardingButton(
                text: 'Commencer',
                icon: Icons.arrow_forward,
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    RouterGenerator.onboardingPhoneVerificationRoute,
                  );
                },
              ),

              const SizedBox(height: 16),

              // Login link
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, RouterGenerator.loginRoute);
                },
                child: Text(
                  'Vous avez déjà un compte ? Se connecter',
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeature({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: const Color(0xFF4CAF50).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: const Color(0xFF4CAF50),
            size: 24,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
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
                description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
