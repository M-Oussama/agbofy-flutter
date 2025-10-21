import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../core/RouterGenerator.dart';
import '../models/article.dart';
import '../constants.dart';
import '../core/states_manages/blocs/article_bloc.dart';
import '../models/screen_params/SearchPayloadParam.dart';

import '../models/Category.dart';
import '../shared_components/product_card.dart';
import '../shared_components/shimmer_widget.dart';
import 'home/components/search_form.dart';

class SearchScreen extends StatefulWidget {
  final SearchPayloadParam payload;

  const SearchScreen({super.key, required this.payload});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  Category? category;
  String? searchKey;

  bool loading = false;

  List<Article> items = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    category = widget.payload.category;
    searchKey = widget.payload.searchKey;
    loadData();
  }

  void loadData() {
    BlocProvider.of<ArticleBloc>(context).add(SearchArticleEvent(
      categoryId: category?.id,
      search: searchKey,
    ));
  }

  @override
  Widget build(BuildContext context) {
    int _column = MediaQuery.of(context).size.width > 500 ? 4 : 2;
    return Scaffold(
      appBar: AppBar(
        title: Text(category?.name?["fr"] ?? "Recherche de produits"),
      ),
      body: BlocListener<ArticleBloc, ArticleState>(
        listener: (context, state) {
          setState(() {
            loading = state is ArticleInitial;
          });

          if (state is ArticleLoaded) {
            setState(() {
              items = state.articles;
            });

            print(items);
          }
        },
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: SearchForm(
                initialValue: searchKey,
                onChanged: (String) {},
                onSaved: (String? c) {},
              ),
            ),
            Expanded(
              child: Visibility(
                visible: !loading,
                replacement: GridView.builder(
                  padding: const EdgeInsets.all(defaultPadding),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: _column,
                    childAspectRatio: 0.8,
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
                        height: 100,
                      ),
                    ),
                  ),
                ),
                child: GridView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: defaultPadding,
                  ),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: _column,
                    childAspectRatio: 0.8,
                    crossAxisSpacing: defaultPadding,
                    mainAxisSpacing: defaultPadding,
                  ),
                  itemCount: items.length,
                  itemBuilder: (context, index) => ProductCard(
                    item: items[index],
                    bgColor: const Color(0xFFEFEFF2),
                    press: () {
                      Navigator.pushNamed(
                        context,
                        RouterGenerator.detailsRoute,
                        arguments: items[index],
                      );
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
