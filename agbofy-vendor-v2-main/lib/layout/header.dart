import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Application Header
class Header extends StatelessWidget {
  final String title;
  final List<Widget>? actions;
  final VoidCallback? onMenuPressed;

  const Header({
    Key? key,
    required this.title,
    this.actions,
    this.onMenuPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.darkBgLight,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Title & Menu
          Row(
            children: [
              if (onMenuPressed != null)
                IconButton(
                  icon: const Icon(Icons.menu),
                  color: AppColors.textPrimary,
                  onPressed: onMenuPressed,
                ),
              Text(
                title,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          // Actions
          if (actions != null)
            Row(
              children: actions!,
            )
          else
            Row(
              children: [
                // Search
                Container(
                  width: 200,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.darkBg,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppColors.borderColor,
                    ),
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Rechercher...',
                      hintStyle: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                      prefixIcon: const Icon(
                        Icons.search,
                        color: AppColors.textSecondary,
                        size: 18,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 16),

                // Notifications
                IconButton(
                  icon: const Icon(Icons.notifications_none),
                  color: AppColors.textSecondary,
                  onPressed: () {},
                ),
                const SizedBox(width: 8),

                // Profile
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.accentCyan.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.account_circle,
                    color: AppColors.accentCyan,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
