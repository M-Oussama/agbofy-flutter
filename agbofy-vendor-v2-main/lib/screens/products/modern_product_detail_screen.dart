import 'package:flutter/material.dart';
import '../../components/modern_ui_components.dart';
import '../../core/theme_constants.dart';
import '../../models/theme/CustomTheme.dart';

class ModernProductDetailScreen extends StatefulWidget {
  const ModernProductDetailScreen({Key? key}) : super(key: key);

  @override
  State<ModernProductDetailScreen> createState() => _ModernProductDetailScreenState();
}

class _ModernProductDetailScreenState extends State<ModernProductDetailScreen> {
  final CustomTheme _theme = CustomTheme.defaultTheme();
  bool _isEditing = false;
  final TextEditingController _nameController = TextEditingController(text: 'Tomates Fraîches');
  final TextEditingController _priceController = TextEditingController(text: '1500');
  final TextEditingController _stockController = TextEditingController(text: '120');
  final TextEditingController _descriptionController = TextEditingController(
    text: 'Tomates fraîches de qualité supérieure, cultivées localement sans pesticides. Idéales pour les salades et les sauces.',
  );

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ModernAppBar(
        title: _isEditing ? 'Modifier le produit' : 'Détail du produit',
        theme: _theme.primary,
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.check : Icons.edit),
            onPressed: () {
              setState(() {
                _isEditing = !_isEditing;
              });
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image du produit avec effet de relief
              Container(
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(BorderRadii.large),
                  boxShadow: ElevationShadows.medium,
                  image: const DecorationImage(
                    image: NetworkImage('https://images.unsplash.com/photo-1592924357228-91a4daadcfea'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 16,
                      right: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          gradient: GradientColors.successGradient,
                          borderRadius: BorderRadius.circular(BorderRadii.medium),
                          boxShadow: ElevationShadows.light,
                        ),
                        child: const Text(
                          'En stock',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Nom du produit
              _isEditing
                  ? ModernTextField(
                      hintText: 'Nom du produit',
                      controller: _nameController,
                      prefixIcon: Icons.shopping_bag,
                    )
                  : Text(
                      _nameController.text,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
              
              const SizedBox(height: 16),
              
              // Prix et stock
              Row(
                children: [
                  Expanded(
                    child: _isEditing
                        ? ModernTextField(
                            hintText: 'Prix (FCFA)',
                            controller: _priceController,
                            keyboardType: TextInputType.number,
                            prefixIcon: Icons.attach_money,
                          )
                        : Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              gradient: GradientColors.primaryGradient,
                              borderRadius: BorderRadius.circular(BorderRadii.medium),
                              boxShadow: ElevationShadows.light,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.attach_money,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '${_priceController.text} FCFA/kg',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _isEditing
                        ? ModernTextField(
                            hintText: 'Stock (kg)',
                            controller: _stockController,
                            keyboardType: TextInputType.number,
                            prefixIcon: Icons.inventory,
                          )
                        : Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              gradient: GradientColors.secondaryGradient,
                              borderRadius: BorderRadius.circular(BorderRadii.medium),
                              boxShadow: ElevationShadows.light,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.inventory,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Stock: ${_stockController.text} kg',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                  ),
                ],
              ),
              
              const SizedBox(height: 24),
              
              // Description
              const Text(
                'Description',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              _isEditing
                  ? ModernTextField(
                      hintText: 'Description du produit',
                      controller: _descriptionController,
                      keyboardType: TextInputType.multiline,
                    )
                  : ModernCard(
                      theme: _theme.card,
                      child: Text(
                        _descriptionController.text,
                        style: const TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    ),
              
              const SizedBox(height: 24),
              
              // Statistiques de vente
              const Text(
                'Statistiques de vente',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ModernStatCard(
                      title: 'Ventes ce mois',
                      value: '85 kg',
                      icon: Icons.trending_up,
                      theme: _theme.primary,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ModernStatCard(
                      title: 'Revenu total',
                      value: '127,500 FCFA',
                      icon: Icons.account_balance_wallet,
                      theme: _theme.secondary,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 24),
              
              // Graphique des ventes
              Container(
                height: 200,
                decoration: BoxDecoration(
                  gradient: GradientColors.cardGradient,
                  borderRadius: BorderRadius.circular(BorderRadii.large),
                  boxShadow: ElevationShadows.medium,
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Ventes hebdomadaires',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: _buildSalesChart(),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Actions
              Row(
                children: [
                  Expanded(
                    child: ModernButton(
                      text: 'Ajouter au stock',
                      icon: Icons.add_circle,
                      onPressed: () {},
                      theme: _theme.success,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ModernButton(
                      text: 'Supprimer',
                      icon: Icons.delete,
                      onPressed: () {},
                      theme: _theme.error,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: ModernFloatingActionButton(
        icon: Icons.qr_code_scanner,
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
        _buildChartBar('Lun', 0.5, _theme.primary),
        _buildChartBar('Mar', 0.7, _theme.primary),
        _buildChartBar('Mer', 0.4, _theme.primary),
        _buildChartBar('Jeu', 0.6, _theme.primary),
        _buildChartBar('Ven', 0.9, _theme.primary),
        _buildChartBar('Sam', 1.0, _theme.primary),
        _buildChartBar('Dim', 0.3, _theme.primary),
      ],
    );
  }

  Widget _buildChartBar(String label, double height, ThemeItem theme) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 20,
          height: 120 * height,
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
}
