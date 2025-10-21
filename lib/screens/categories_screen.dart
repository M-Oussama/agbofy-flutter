import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../constants.dart';
import '../core/RouterGenerator.dart';
import '../core/repositories/AppRepository.dart';
import '../core/states_manages/blocs/category_bloc.dart';
import '../models/Category.dart';
import '../models/screen_params/SearchPayloadParam.dart';
import '../shared_components/category_grid_item_card.dart';
import '../shared_components/shimmer_widget.dart';
import 'home/components/search_form.dart';

class CategoriesScreen extends StatefulWidget { 
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  List<Category> categories = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() {
    setState(() {
      categories = AppRepository().categories;
    });
    BlocProvider.of<CategoryBloc>(context).add(LoadCategoriesEvent());
  }

  @override
  Widget build(BuildContext context) {
    int _column = MediaQuery.of(context).size.width > 500 ? 4 : 2;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories"),
      ),
      body: BlocListener<CategoryBloc, CategoryState>(
        listener: (context, state) {
          setState(() {
            isLoading = state is CategoryInitial;
          });
          if (state is CategoriesLoaded) {
            setState(() {
              categories = state.categories!;
            });
          }
          if (state is CategoriesError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: SearchForm(
                onChanged: (value) {
                  // debounce
                  print(value);
                  setState(() {
                    categories = AppRepository()
                        .categories
                        .where((element) => (element.name!["fr"] ?? "")
                            .toString()
                            .toLowerCase()
                            .contains(value.toLowerCase()))
                        .toList();
                  });
                },
                onSaved: (String? value) {},
              ),
            ),
            Expanded(
              child: Visibility(
                visible: !isLoading,
                replacement: GridView.builder(
                  padding: const EdgeInsets.all(defaultPadding),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: _column,
                    childAspectRatio: 0.95,
                    crossAxisSpacing: defaultPadding,
                    mainAxisSpacing: defaultPadding,
                  ),
                  itemCount: 10,
                  itemBuilder: (context, index) => const Padding(
                    padding: EdgeInsets.all(
                      4.0,
                    ),
                    child: ShimmerWidget(
                      SizedBox(
                        width: 100,
                      ),
                    ),
                  ),
                ),
                child: GridView.builder(
                  padding: const EdgeInsets.all(defaultPadding),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: _column,
                    childAspectRatio: 0.95,
                    crossAxisSpacing: defaultPadding,
                    mainAxisSpacing: defaultPadding,
                  ),
                  itemCount: categories.length,
                  itemBuilder: (context, index) => CategoryGridItemCard( 
                    category: categories[index],
                    press: () {
                      Navigator.pushNamed(
                          context, RouterGenerator.searchProductRoute,
                          arguments: SearchPayloadParam(
                            category: categories[index],
                          ));
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
