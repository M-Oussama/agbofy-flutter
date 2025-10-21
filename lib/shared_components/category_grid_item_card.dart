import 'package:flutter/material.dart';
import '/models/Category.dart';

import '../constants.dart';

class CategoryGridItemCard extends StatefulWidget {
  const CategoryGridItemCard({
    Key? key,
    required this.category,
    required this.press,
  }) : super(key: key);

  final Category category;
  final VoidCallback press;

  @override
  State<CategoryGridItemCard> createState() => _CategoryGridItemCardState();
}

class _CategoryGridItemCardState extends State<CategoryGridItemCard> {
  List<Color> colors = [
    const Color(0xFFF399FF),
    const Color(0xFFFF9C59),
    const Color(0xFF5D9FFF),
    const Color(0xFF5DFFB6),
    const Color(0xFFFFF25D),
    const Color(0xFFFF5D5D),
    const Color(0xFF9C59FF),
    const Color(0xFF5DCEFF),
  ];

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return OutlinedButton(
      onPressed: widget.press,
      style: OutlinedButton.styleFrom(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(defaultBorderRadius)),
        ),
        backgroundColor: calculateColor(widget.category.id!),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: defaultPadding / 4.4, vertical: defaultPadding / 1.2),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  height: size.width * (size.width > 500 ? 0.1 : 0.25),
                  width: size.width * (size.width > 500 ? 0.1 : 0.25),
                  decoration: BoxDecoration(
                    color: calculateColor(widget.category.id!),
                    borderRadius: BorderRadius.circular(
                        size.width * (size.width > 500 ? 0.1 : 0.25)),
                    image: widget.category.image == null ||
                            (widget.category.image ?? "").isEmpty
                        ? DecorationImage( 
                            image: AssetImage('assets/images/placeholder.png'),
                            fit: BoxFit.cover,
                          )
                        : DecorationImage( 
                            image: NetworkImage(widget.category.image ?? ""),
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    widget.category.name!["fr"] ?? "",
                    textAlign: TextAlign.start,
                    maxLines: 2,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  calculateColor(String s) {
    // s = 4b2b3c4d5e6f-1a2b3c4d5e6f-8a2b3c4d5e6f-9a2b3c4d5e6f-0a2b3c4d5e6f-1a2b3c4d5e6f-2a2b3c4d5e6f-3a2b3c4d5e6f-4a2b3c4d5e6f-5a2b3c4d5e6f-6a2b3c4d5e6f-7a2b3c4d5e6f-8a2b3c4d5e6f-9a2b3c4d5e6f-0a2b3c4d5e6f-1a2b3c4d5e6f-2a2b3c4d5e6f-3a2b3c4d5e6f-4a2b3c4d5e6f-5a2b3c4d5e6f-6a2b3c4d5e6f-7a2b3c4d5e6f-8a2b3c4d5e6f-9a2b3c4d5e6f-0a2b3c4d5e6f-1a2b3c4d5e6f-2a2b3c4d5e6f-3a2b3c4d5e6f-4a2b3c4d5e6f-5a2b3c4d5e6f-6a2b3c4d5e6f-7a2b3c4d5e6f-8a2b3c4d5e6f-9a2b3c4d5e6f-0a2b3c4d5e6f-1a2b3c4d5e6f-2a2b3c4d5e6f-3a2b3c4d5e6f-4a2b3c4d5e6f-5a2b3c4d5e6f-6a2b3c
    int sum = 0;
    for (int i = 0; i < s.length; i++) {
      sum += s.codeUnitAt(i);
    }
    return Colors.white;
  }
}
