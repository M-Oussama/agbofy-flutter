import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Sidebar Navigation
class Sidebar extends StatelessWidget {
  final VoidCallback? onClose;

  const Sidebar({
    Key? key,
    this.onClose,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.darkBgLight,
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Agbofy',
                  style: TextStyle(
                    color: AppColors.accentCyan,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (onClose != null)
                  IconButton(
                    icon: const Icon(Icons.close),
                    color: AppColors.textSecondary,
                    onPressed: onClose,
                  ),
              ],
            ),
          ),

          const Divider(color: AppColors.dividerColor),

          // Menu Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              children: [
                _SidebarItem(
                  icon: Icons.dashboard,
                  label: 'Dashboard',
                  isActive: true,
                  onTap: () {},
                ),
                _SidebarItem(
                  icon: Icons.shopping_bag,
                  label: 'Produits',
                  onTap: () {},
                ),
                _SidebarItem(
                  icon: Icons.receipt,
                  label: 'Commandes',
                  onTap: () {},
                ),
                _SidebarItem(
                  icon: Icons.people,
                  label: 'Clients',
                  onTap: () {},
                ),
                _SidebarItem(
                  icon: Icons.analytics,
                  label: 'Analytiques',
                  onTap: () {},
                ),
                _SidebarItem(
                  icon: Icons.settings,
                  label: 'Paramètres',
                  onTap: () {},
                ),
              ],
            ),
          ),

          // Footer
          const Divider(color: AppColors.dividerColor),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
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
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mon Compte',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Paramètres',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Sidebar Menu Item
class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.icon,
    required this.label,
    this.isActive = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: isActive ? AppColors.accentCyan.withOpacity(0.1) : null,
        borderRadius: BorderRadius.circular(8),
        border: isActive
            ? Border.all(
                color: AppColors.accentCyan.withOpacity(0.3),
              )
            : null,
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isActive ? AppColors.accentCyan : AppColors.textSecondary,
          size: 20,
        ),
        title: Text(
          label,
          style: TextStyle(
            color: isActive ? AppColors.accentCyan : AppColors.textSecondary,
            fontSize: 14,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      ),
    );
  }
}
