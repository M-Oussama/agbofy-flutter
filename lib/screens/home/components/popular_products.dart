import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '/core/RouterGenerator.dart';
import '/models/Product.dart';
import '/models/article.dart';

import '../../../constants.dart';
import '../../../core/states_manages/blocs/article_bloc.dart';
import '../../../shared_components/shimmer_widget.dart';
import '../../../shared_components/product_card.dart';
import 'section_title.dart';

class PopularProducts extends StatefulWidget {
  const PopularProducts({
    Key? key,
  }) : super(key: key);

  @override
  State<PopularProducts> createState() => _PopularProductsState();
}

class _PopularProductsState extends State<PopularProducts> {
  bool loading = false;

  List<Article> items = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData();

  }

  void loadData() {
    BlocProvider.of<ArticleBloc>(context).add(ArticleLoadEvent());
  }
  @override
  Widget build(BuildContext context) {
    int _column = MediaQuery.of(context).size.width > 500 ? 4 : 2;
    return BlocListener<ArticleBloc, ArticleState>(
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
      child: Visibility(
        visible: !loading,
        replacement: GridView.builder(

          gridDelegate:   SliverGridDelegateWithFixedCrossAxisCount(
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
            child: ShimmerWidget(SizedBox(
              height: 100,
            )),
          ),
        ),
        child: GridView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: defaultPadding),
          gridDelegate:   SliverGridDelegateWithFixedCrossAxisCount(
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
              Navigator.pushNamed(context, RouterGenerator.detailsRoute,
                  arguments: items[index]);
            },
          ),
        ),
      ),
    );
  }

}
/*
          List.generate(
              demo_product.length,
              (index) => Padding(
                padding: const EdgeInsets.only(right: defaultPadding),
                child: ProductCard(
                  title: demo_product[index].title,
                  image: demo_product[index].image,
                  price: demo_product[index].price,
                  bgColor: demo_product[index].bgColor,
                  press: () {},
                ),
              ),
            ),
 */
