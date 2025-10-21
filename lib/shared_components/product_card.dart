import 'package:flutter/material.dart';
import '/core/extensions.dart';
import '/models/article.dart';

import '../constants.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    Key? key,
    required this.item,
    required this.press,
    required this.bgColor,
  }) : super(key: key);
  final Article item;
  final VoidCallback press;

  final Color bgColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: press,
      child: Container(
        width: 154,
        padding: const EdgeInsets.all(defaultPadding / 2),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(defaultBorderRadius)),
        ),
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(
                      defaultBorderRadius,
                    ),
                  ),
                ),
                child: item.images == null || (item.images ?? []).isEmpty
                    ? Image.asset(
                        "assets/images/placeholder.png",
                        height: 132,
                        fit: BoxFit.cover,
                      )
                    :Image.network(
                    item.images![0],
                    errorBuilder: (context, url, error) 
                    =>  Image.asset(
                        "assets/images/placeholder.png",
                        height: 132,
                        fit: BoxFit.cover,
                      ),
                    loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                      if (loadingProgress == null) {
                        return child;
                      } else {
                        return Center(child: CircularProgressIndicator()); 
                      }
                    },
    fit: BoxFit.cover,
  ),
              ),
            ),
            const SizedBox(height: defaultPadding / 2),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${item.getName()}",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.black),
                ),
                const SizedBox(width: defaultPadding / 4),
                Text(
                  "${item.price ?? 0}".formatCurrency(),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
