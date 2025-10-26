import 'package:flutter/material.dart';
import 'package:simple_grid/simple_grid.dart';

import '../components/home/home_card_widget.dart';
import '../core/constants.dart';
import '../theme/app_theme.dart';
import '../widgets/app_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(vertical: SIZE),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SpGrid(
              runAlignment: WrapAlignment.spaceBetween,
              spacing: SIZE,
              runSpacing: SIZE,
              children: List.generate(
                homeItemList.length,
                (index) => SpGridItem(
                  lg: 3,
                  xs: 6,
                  child: HomeCardWidget(
                    index: index,
                    data: homeItemList,
                    selectedIndex: selectedIndex,
                    press: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            SpGrid(
              runSpacing: SIZE,
              spacing: SIZE,
              children: [
                SpGridItem(
                  xs: 12,
                  sm:12,
                  md:4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppSectionHeader(title: "Resultats"),
                      AppCard(
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          height: 200,
                          child: Center(
                            child: Text(
                              "Graphique des résultats",
                              style: AppTheme.bodyMedium.copyWith(
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                SpGridItem(
                  xs: 12,
                  sm:12,
                  md:8,

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppSectionHeader(title: "Graphes de Statistiques"),
                      AppCard(
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          height: 200,
                          child: Center(
                            child: Text(
                              "Graphiques statistiques",
                              style: AppTheme.bodyMedium.copyWith(
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
