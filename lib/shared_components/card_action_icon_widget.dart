
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';

import '../constants.dart';
import '../core/AppInit.dart';
import '../core/RouterGenerator.dart';
import '../core/repositories/AppRepository.dart';

class CardActionIconWidget extends StatelessWidget {
  const CardActionIconWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 40,
      child: ValueListenableBuilder<Box>(
          valueListenable: AppInit.hiveSettingBox.listenable(
              keys: ["$storageKey$storageCartSuffix"]),
          builder: (context, box, widget) {
            String q = "0";
            if (AppRepository().carts.isNotEmpty) {
              int _q = AppRepository().carts.fold(
                  0,
                      (value, element) =>
                  (value ?? 0) + element.quantity);
              q = _q < 10 ? "$_q" : "9+";
            }
            return Stack(
              children: [
                Positioned.fill(
                  child: IconButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed(
                          RouterGenerator.shoppingRoute);
                    },
                    icon: Icon(
                      AppRepository().carts.isNotEmpty
                          ? Icons.shopping_cart
                          : Icons.shopping_cart_outlined,
                    ),
                  ),
                ),
                Positioned(
                    top: 10.0,
                    right: 4,
                    child: Visibility(
                      visible: AppRepository().carts.isNotEmpty,
                      child: Container(
                        height: 14.0,
                        width: 14.0,
                        decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius:
                            BorderRadius.circular(30)),
                        child: Center(
                          child: Text(
                            "${q}",
                            style: const TextStyle(
                                color: Colors.white, fontSize: 8),
                          ),
                        ),
                      ),
                    )),
              ],
            );
          }),
    );
  }
}
