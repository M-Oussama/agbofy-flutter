import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '/core/repositories/AppRepository.dart';
import '/models/Category.dart';

import '../../../constants.dart';
import '../../../core/RouterGenerator.dart';
import '../../../core/states_manages/blocs/category_bloc.dart';
import '../../../models/screen_params/SearchPayloadParam.dart';
import '../../../shared_components/category_card.dart';
import '../../../shared_components/shimmer_widget.dart';

class Categories extends StatefulWidget {
  const Categories({
    Key? key,
  }) : super(key: key);

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
  List<Category> categories = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CategoryBloc, CategoryState>(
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
      child: SizedBox(
        height: 50,
        child: Visibility(
          visible: !isLoading,
          replacement: ListView.separated(
            scrollDirection: Axis.horizontal,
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
            separatorBuilder: (context, index) => const SizedBox(
              width: defaultPadding,
            ),
          ),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            // max 5 categories
            itemCount: categories.length > 5 ? 5 : categories.length,

            itemBuilder: (context, index) => CategoryCard(
              category: categories[index],
              press: () {
                Navigator.pushNamed(context, RouterGenerator.searchProductRoute,
                    arguments: SearchPayloadParam(
                      category: categories[index],
                    ));
              },
            ),
            separatorBuilder: (context, index) => const SizedBox(
              width: defaultPadding,
            ),
          ),
        ),
      ),
    );
  }

  void loadData() {
    setState(() {
      categories = AppRepository().categories;
    });
    BlocProvider.of<CategoryBloc>(context).add(LoadCategoriesEvent());
  }
}
