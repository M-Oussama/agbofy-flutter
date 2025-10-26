import 'package:agbofy_merchant_app/core/models/Article.dart';
import 'package:agbofy_merchant_app/core/state_manager/bloc/article_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_grid/simple_grid.dart';

import '../components/catalog/catalog_card_product.dart';
import '../components/catalog/catalog_list_product.dart';
import '../components/catalog/catalog_topbar.dart';
import '../components/shared/empty_widget.dart';
import '../core/constants.dart';
import '../core/router_generator.dart';

class CatalogScreen extends StatefulWidget {
  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  bool isListVisible = true;
  bool isLoading = false;

  List<Article> datas = [];

  @override
  void initState() {
    fetchDatas();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ArticleBloc, ArticleState>(
      listener: (context, state) {
        setState(() {
          isLoading = state is ArticleLoading;
        });
        if (state is ArticlesLoaded) {
          datas = state.data;
          setState(() {});
        }
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        floatingActionButton:( datas.isNotEmpty || !isLoading)
            ? null
            : FloatingActionButton(
                onPressed: () {
                  Navigator.of(context).pushNamed(RouterGenerator.catalogadd);
                },
                elevation: 5,
                backgroundColor: primaryColor,
                tooltip: 'Ajouter un catalogue',
                child: const Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 27,
                ),
              ),
        body: RefreshIndicator(
          onRefresh: () async {
            fetchDatas();
          },
          child: ListView(
            children: [
              if (isLoading)
                const LinearProgressIndicator(
                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                ),
              if (datas.isEmpty || isLoading)
                Center(
                  child: EmptyWidget(
                    emptyText: "Aucun catalogue n'a encore eÌteÌ creÌe",
                    loading: isLoading,
                  ),
                ),
              if (datas.isNotEmpty && !isLoading)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CatalogTopBar(
                      onListPressed: () {
                        setState(() {
                          isListVisible = true;
                        });
                      },
                      onAppsPressed: () {
                        setState(() {
                          isListVisible = false;
                        });
                      },
                      onSubmitted: (String querry) {
                        fetchDatas(q: querry);
                      },
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: SpGrid(
                        runAlignment: WrapAlignment.spaceBetween,
                        spacing: 10,
                        runSpacing: 10,
                        children: List.generate(
                          datas.length,
                          (index) => SpGridItem(
                            sm: 4,
                            xs: isListVisible ? 12 : 6,
                            child: isListVisible
                                ? CatalogListProduct(
                                    data: datas[index],
                                    onTap: () {
                                      Navigator.of(context).pushNamed(
                                          RouterGenerator.catalogdetailproduit,
                                          arguments: datas[index].id!);
                                    },
                                  )
                                : CatalogCardProduct(
                                    data: datas[index],
                                    onTap: () {
                                      Navigator.of(context).pushNamed(
                                          RouterGenerator.catalogdetailproduit,
                                          arguments: datas[index].id!);
                                    },
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  void fetchDatas({String? q = ""}) {
    BlocProvider.of<ArticleBloc>(context)
        .add(FetchListArticlesEvent(filter: q));
  }
}

