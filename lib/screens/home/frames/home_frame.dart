import 'package:flutter/material.dart';

import '../../../constants.dart';
import '../../../core/Debouncer.dart';
import '../../../core/RouterGenerator.dart';
import '../../../models/screen_params/SearchPayloadParam.dart';
import '../components/categories.dart';
import '../components/popular_products.dart';
import '../components/search_form.dart';
import '../components/section_title.dart';

class HomeFrame extends StatefulWidget {
  const HomeFrame({super.key});

  @override
  State<HomeFrame> createState() => _HomeFrameState();
}

class _HomeFrameState extends State<HomeFrame> {
  // timer debounce

  final _debouncer = Debouncer(milliseconds: 500);

  void _search(String? query) {
    _debouncer.run(() {
      Navigator.pushNamed(context, RouterGenerator.searchProductRoute,
          arguments: SearchPayloadParam(
            searchKey: query,
          ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(defaultPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: defaultPadding),
            child: SearchForm(
              onChanged: (String) {
                // debounce
                print(String);
                _search(String);
              },
              onSaved: (String? v) {},
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: defaultPadding),
            child: SectionTitle(
              title: "Catégories",
              pressSeeAll: () {
                Navigator.pushNamed(context, RouterGenerator.categoriesRoute);
              },
            ),
          ),
          const Categories(),
          const SizedBox(height: defaultPadding),
          const Expanded(
            child: PopularProducts(), 
          ),
        ],
      ),
    );
  }
}
