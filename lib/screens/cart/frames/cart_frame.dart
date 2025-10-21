import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import '/core/extensions.dart';

import '../../../constants.dart';
import '../../../core/AppInit.dart';
import '../../../core/RouterGenerator.dart';
import '../../../core/repositories/AppRepository.dart';
import '../../../models/cart.dart';

class CartFrame extends StatefulWidget {
  const CartFrame({super.key});

  @override
  State<CartFrame> createState() => _CartFrameState();
}

class _CartFrameState extends State<CartFrame> {
  @override
  Widget build(BuildContext context) {

    Size size = MediaQuery.of(context).size;
    return ValueListenableBuilder<Box>(
        valueListenable: AppInit.hiveSettingBox
            .listenable(keys: ["$storageKey$storageCartSuffix"]),
        builder: (context, box, widget) {
          List<Cart> carts = AppRepository().carts;

          return Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 16.0, vertical: 16.0 * 0.5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 5,
                ),
                Expanded(
                  child: ListView.separated(
                    itemCount: carts.length,
                    itemBuilder: (context, index) {
                      Cart cart = carts[index];
                      print(cart.toJson());
                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 12),
                        height: 60,
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                decoration: cart.article.image == null &&
                                        (cart.article.images ?? []).isEmpty
                                    ? const BoxDecoration(
                                        // color: Colors.pink,
                                        image: DecorationImage(
                                          image: AssetImage(
                                            "assets/logos/logo.png",
                                          ),
                                        ),
                                      )
                                    : BoxDecoration(
                                        image: DecorationImage(
                                          image: NetworkImage(
                                            cart.article.images![0],
                                          ),
                                        ),
                                      ),
                              ),
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Expanded(
                              flex: 3,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${cart.article.getName()}",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text("${cart.article.price}".formatCurrency(),
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w400)),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      AppRepository()
                                          .decrementCartItemQuantity(cart);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                          border: Border.all(
                                            color: Colors.black12,
                                          ),
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(30)),
                                          color: cart.quantity == 1
                                              ? Colors.transparent
                                              : primaryColor),
                                      padding: const EdgeInsets.all(4),
                                      child: Icon(
                                        Icons.remove,
                                        color: cart.quantity == 1
                                            ? null
                                            : Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    "${cart.quantity}",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      AppRepository()
                                          .incrementCartItemQuantity(cart);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.transparent,
                                        ),
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(30)),
                                        color: primaryColor,
                                      ),
                                      padding: const EdgeInsets.all(4),
                                      child: const Icon(
                                        Icons.add,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return const Divider();
                    },
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Total articles",
                            style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                                color: Colors.grey)),
                        Text("${carts.length}",
                            style: const TextStyle(
                                fontWeight: FontWeight.w500, fontSize: 16))
                      ],
                    ),
                    const Divider(
                      color: Colors.black12,
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Montant total",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        Text(
                            "${AppRepository().totalCartPrice()}"
                                .formatCurrency(),
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16))
                      ],
                    ),
                    const SizedBox(
                      height: 40,
                    ),
                    GestureDetector(
                      onTap: carts.isEmpty
                          ? null
                          : () {
                              Navigator.of(context)
                                  .pushNamed(RouterGenerator.checkoutRoute);
                            },
                      child: Container(
                        width: size.width,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: carts.isEmpty
                              ? Colors.grey.shade200
                              : primaryColor,
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                        child: const Text(
                          "Commander maintenant",
                          style: TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  ],
                )
              ],
            ),
          );
        });
  }
}
