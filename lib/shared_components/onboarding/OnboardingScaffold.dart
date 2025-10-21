import 'package:flutter/material.dart';
import '../../core/services/OnboardingService.dart';

/// Reusable scaffold for onboarding screens with progress indicator and back button
class OnboardingScaffold extends StatelessWidget {
  final int currentStep;
  final String title;
  final String? subtitle;
  final Widget child;
  final VoidCallback? onBack;
  final bool showProgress;
  final bool canGoBack;

  const OnboardingScaffold({
    Key? key,
    required this.currentStep,
    required this.title,
    this.subtitle,
    required this.child,
    this.onBack,
    this.showProgress = true,
    this.canGoBack = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final progress = currentStep / OnboardingService.totalSteps;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: canGoBack
            ? IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black87),
                onPressed: onBack ?? () => Navigator.of(context).pop(),
              )
            : null,
        automaticallyImplyLeading: canGoBack,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress indicator
            if (showProgress)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Étape $currentStep/${OnboardingService.totalSteps}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '${(progress * 100).toInt()}%',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: Colors.grey[200],
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFF4CAF50),
                        ),
                        minHeight: 6,
                      ),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 32),

            // Title and subtitle
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      subtitle!,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                        height: 1.5,
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Content
            Expanded(
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}
