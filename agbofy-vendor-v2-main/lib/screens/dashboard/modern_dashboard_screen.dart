import 'package:flutter/material.dart';
import '../../components/modern_ui_components.dart';
import '../../core/theme_constants.dart';
import '../../models/theme/CustomTheme.dart';

class ModernDashboardScreen extends StatefulWidget {
  const ModernDashboardScreen({Key? key}) : super(key: key);

  @override
  State<ModernDashboardScreen> createState() => _ModernDashboardScreenState();
}

class _ModernDashboardScreenState extends State<ModernDashboardScreen> {
  int _currentIndex = 0;
  final CustomTheme _theme = CustomTheme.defaultTheme();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ModernAppBar(
        title: 'Tableau de bord',
        theme: _theme.primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cartes de statistiques
              Row(
                children: [
                  Expanded(
                    child: ModernStatCard(
                      title: 'Commandes',
                      value: '124',
                      icon: Icons.shopping_bag,
                      theme: _theme.primary,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ModernStatCard(
                      title: 'Revenus',
                      value: '1.2M FCFA',
                      icon: Icons.attach_money,
                      theme: _theme.secondary,
                      onTap: () {},
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ModernStatCard(
                      title: 'Produits',
                      value: '48',
                      icon: Icons.inventory,
                      theme: _theme.ternary,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ModernStatCard(
                      title: 'Clients',
                      value: '256',
                      icon: Icons.people,
                      theme: _theme.success,
                      onTap: () {},
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 24),
              
              // Graphique des ventes
              Container(
                height: 300,
                decoration: BoxDecoration(
                  gradient: GradientColors.cardGradient,
                  borderRadius: BorderRadius.circular(BorderRadii.large),
                  boxShadow: ElevationShadows.medium,
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Ventes mensuelles',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            gradient: GradientColors.primaryGradient,
                            borderRadius: BorderRadius.circular(BorderRadii.medium),
                            boxShadow: ElevationShadows.light,
                          ),
                          child: const Text(
                            '2023',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: _buildSalesChart(),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Commandes récentes
              const Text(
                'Commandes récentes',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ModernDataTable(
                columns: const ['ID', 'Client', 'Montant', 'Statut'],
                rows: [
                  [
                    const Text('#1234'),
                    const Text('Jean Dupont'),
                    const Text('15,000 FCFA'),
                    _buildStatusChip('Livré', Colors.green),
                  ],
                  [
                    const Text('#1235'),
                    const Text('Marie Claire'),
                    const Text('8,500 FCFA'),
                    _buildStatusChip('En cours', Colors.orange),
                  ],
                  [
                    const Text('#1236'),
                    const Text('Paul Martin'),
                    const Text('22,000 FCFA'),
                    _buildStatusChip('En attente', Colors.blue),
                  ],
                  [
                    const Text('#1237'),
                    const Text('Sophie Leclerc'),
                    const Text('5,000 FCFA'),
                    _buildStatusChip('Annulé', Colors.red),
                  ],
                ],
                theme: _theme.card,
                onRowTap: (index) {
                  // Gérer le tap sur une ligne
                },
              ),
              
              const SizedBox(height: 24),
              
              // Produits populaires
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Produits populaires',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ModernButton(
                    text: 'Voir tout',
                    onPressed: () {},
                    theme: _theme.secondary,
                    width: 100,
                    height: 36,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 180,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildProductCard('Tomates', '1500 FCFA/kg', '120 kg', _theme.card),
                    _buildProductCard('Pommes', '2000 FCFA/kg', '85 kg', _theme.card),
                    _buildProductCard('Poulet', '3500 FCFA/kg', '65 kg', _theme.card),
                    _buildProductCard('Riz', '1200 FCFA/kg', '200 kg', _theme.card),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: _theme.primary.surfaceColor,
        unselectedItemColor: Colors.grey,
        elevation: 8,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Tableau',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Commandes',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory),
            label: 'Produits',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics),
            label: 'Rapports',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Paramètres',
          ),
        ],
      ),
      floatingActionButton: ModernFloatingActionButton(
        icon: Icons.add,
        onPressed: () {},
        theme: _theme.primary,
      ),
    );
  }

  Widget _buildSalesChart() {
    // Simuler un graphique avec des barres colorées
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildChartBar('Jan', 0.3, _theme.primary),
        _buildChartBar('Fév', 0.5, _theme.primary),
        _buildChartBar('Mar', 0.7, _theme.primary),
        _buildChartBar('Avr', 0.4, _theme.primary),
        _buildChartBar('Mai', 0.6, _theme.primary),
        _buildChartBar('Juin', 0.8, _theme.primary),
        _buildChartBar('Juil', 0.9, _theme.secondary),
        _buildChartBar('Août', 0.75, _theme.secondary),
        _buildChartBar('Sep', 0.65, _theme.secondary),
        _buildChartBar('Oct', 0.85, _theme.secondary),
        _buildChartBar('Nov', 0.95, _theme.secondary),
        _buildChartBar('Déc', 1.0, _theme.secondary),
      ],
    );
  }

  Widget _buildChartBar(String label, double height, ThemeItem theme) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 20,
          height: 180 * height,
          decoration: BoxDecoration(
            gradient: theme.gradient,
            borderRadius: BorderRadius.circular(BorderRadii.small),
            boxShadow: ElevationShadows.light,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildStatusChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(BorderRadii.small),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildProductCard(String name, String price, String stock, ThemeItem theme) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 16),
      child: ModernCard(
        theme: theme,
        onTap: () {},
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: _theme.primary.surfaceColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.edit,
                    size: 16,
                    color: _theme.primary.surfaceColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              price,
              style: TextStyle(
                color: _theme.primary.surfaceColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Stock: $stock',
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 8),
            ModernProgressIndicator(
              value: 0.7,
              theme: _theme.primary,
              height: 5,
            ),
          ],
        ),
      ),
    );
  }
}
