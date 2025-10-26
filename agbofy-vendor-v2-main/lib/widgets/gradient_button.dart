import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Gradient Button with Neon Effect
class GradientButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Gradient? gradient;
  final bool isLoading;
  final double borderRadius;
  final EdgeInsets padding;
  final double? width;
  final TextStyle? textStyle;
  final bool isDisabled;

  const GradientButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.gradient,
    this.isLoading = false,
    this.borderRadius = 12,
    this.padding = const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
    this.width,
    this.textStyle,
    this.isDisabled = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final defaultGradient = AppColors.gradientAccent;
    final finalGradient = gradient ?? defaultGradient;

    return Container(
      width: width,
      decoration: BoxDecoration(
        gradient: isDisabled
            ? LinearGradient(
                colors: [
                  AppColors.textTertiary.withOpacity(0.5),
                  AppColors.textTertiary.withOpacity(0.3),
                ],
              )
            : finalGradient,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: isDisabled
            ? []
            : [
                BoxShadow(
                  color: AppColors.accentCyan.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading || isDisabled ? null : onPressed,
          borderRadius: BorderRadius.circular(borderRadius),
          child: Padding(
            padding: padding,
            child: isLoading
                ? SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation(
                        AppColors.textPrimary,
                      ),
                    ),
                  )
                : Text(
                    label,
                    style: textStyle ??
                        TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                    textAlign: TextAlign.center,
                  ),
          ),
        ),
      ),
    );
  }
}
