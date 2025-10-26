import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../layout/app_layout.dart';
import '../widgets/stat_card.dart';
import '../widgets/glass_card.dart';
import '../widgets/gradient_button.dart';

/// Dashboard Screen
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Tableau de Bord',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats Row
          GridView.count(
            crossAxisCount: MediaQuery.of(context).size.width > 1200 ? 4 : 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              StatCard(
                title: 'Revenus Totaux',
                value: '₦2,450,000',
                subtitle: '+12% ce mois',
                icon: Icons.trending_up,
                iconColor: AppColors.successGreen,
                showTrend: true,
                trendValue: '+12%',
                isTrendPositive: true,
              ),
              StatCard(
                title: 'Commandes',
                value: '248',
                subtitle: '+8 aujourd\'hui',
                icon: Icons.shopping_bag,
                iconColor: AppColors.accentCyan,
                showTrend: true,
                trendValue: '+8',
                isTrendPositive: true,
              ),
              StatCard(
                title: 'Produits',
                value: '156',
                subtitle: '12 en rupture',
                icon: Icons.inventory_2,
                iconColor: AppColors.warningOrange,
              ),
              StatCard(
                title: 'Clients',
                value: '1,234',
                subtitle: '+45 cette semaine',
                icon: Icons.people,
                iconColor: AppColors.infoBlue,
                showTrend: true,
                trendValue: '+45',
                isTrendPositive: true,
              ),
            ],
          ),

          const SizedBox(height: 32),

          // Recent Orders Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Commandes Récentes',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GradientButton(
                label: 'Voir tout',
                onPressed: () {},
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 16,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Orders Table
          GlassCard(
            padding: EdgeInsets.zero,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: const [
                  DataColumn(
                    label: Text(
                      'ID Commande',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Client',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Montant',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Statut',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  DataColumn(
                    label: Text(
                      'Date',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
                rows: [
                  _buildOrderRow('#ORD-001', 'Adekunle Okafor', '₦45,000', 'Livrée', '2025-10-26'),
                  _buildOrderRow('#ORD-002', 'Chioma Nwankwo', '₦32,500', 'En cours', '2025-10-25'),
                  _buildOrderRow('#ORD-003', 'Tunde Adeyemi', '₦58,000', 'En attente', '2025-10-24'),
                  _buildOrderRow('#ORD-004', 'Zainab Hassan', '₦28,000', 'Livrée', '2025-10-23'),
                  _buildOrderRow('#ORD-005', 'Emeka Okonkwo', '₦41,500', 'Annulée', '2025-10-22'),
                ],
              ),
            ),
          ),

          const SizedBox(height: 32),

          // Quick Actions
          const Text(
            'Actions Rapides',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: GradientButton(
                  label: '+ Ajouter un Produit',
                  onPressed: () {},
                  gradient: AppColors.gradientSuccess,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: GradientButton(
                  label: 'Voir Analytiques',
                  onPressed: () {},
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: GradientButton(
                  label: 'Paramètres',
                  onPressed: () {},
                  gradient: AppColors.gradientWarning,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  DataRow _buildOrderRow(
    String id,
    String client,
    String amount,
    String status,
    String date,
  ) {
    Color statusColor = AppColors.textSecondary;
    if (status == 'Livrée') {
      statusColor = AppColors.successGreen;
    } else if (status == 'En cours') {
      statusColor = AppColors.accentCyan;
    } else if (status == 'En attente') {
      statusColor = AppColors.warningOrange;
    } else if (status == 'Annulée') {
      statusColor = AppColors.errorRed;
    }

    return DataRow(
      cells: [
        DataCell(
          Text(
            id,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        DataCell(
          Text(
            client,
            style: const TextStyle(color: AppColors.textPrimary),
          ),
        ),
        DataCell(
          Text(
            amount,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: statusColor.withOpacity(0.3)),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: statusColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        DataCell(
          Text(
            date,
            style: const TextStyle(color: AppColors.textSecondary),
          ),
        ),
      ],
    );
  }
}
