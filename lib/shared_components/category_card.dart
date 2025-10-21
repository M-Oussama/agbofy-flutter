import 'package:flutter/material.dart';
import '/models/Category.dart';

import '../constants.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({
    Key? key,
    required this.category,
    required this.press,
  }) : super(key: key);

  final Category category;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: press,
      style: OutlinedButton.styleFrom(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(defaultBorderRadius)),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
            vertical: defaultPadding / 2, horizontal: defaultPadding / 4),
        child: Row(
          children: [
            SizedBox(
              height: 36,
              width: 36,
              child: category.image == null || (category.image ?? "").isEmpty
                  ? Image.asset(
                      "assets/images/placeholder.png",
                      height: 50,
                      fit: BoxFit.cover,
                    )
                  : Image.network(
                      category.image ?? "", 
                      errorBuilder: (context, url, error) =>
                       Image.asset(
                      "assets/images/placeholder.png",
                      height: 50,
                      fit: BoxFit.cover,
                    ), 
                      loadingBuilder: (BuildContext context, Widget child,
                          ImageChunkEvent? loadingProgress) {
                        if (loadingProgress == null) {
                          return child; 
                        } else {
                          return Center(
                              child:
                                  CircularProgressIndicator()); 
                        }
                      },
                      fit: BoxFit.cover,
                    ),
            ),
            const SizedBox(width: defaultPadding / 2),
            Text(
              category.name!["fr"] ?? "",
              style: Theme.of(context).textTheme.titleSmall,
            )
          ],
        ),
      ),
    );
  }
}
