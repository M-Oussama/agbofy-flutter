import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../constants.dart';
import '../../core/AppInit.dart';
import '../../core/RouterGenerator.dart';
import '../../core/repositories/AppRepository.dart';
import '../cart/frames/cart_frame.dart';

class ShoppinngScreen extends StatefulWidget {
  const ShoppinngScreen({Key? key}) : super(key: key);

  @override
  State<ShoppinngScreen> createState() => _ShoppinngScreenState();
}

class _ShoppinngScreenState extends State<ShoppinngScreen> {
  final TextEditingController _codeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Mon panier",
        ),
        actions: [
          IconButton(
              onPressed: () {
                // dialog confirm clear cart
                showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                // warnig yellow icon
                                const Icon(
                                  Icons.warning_amber_rounded,
                                  color: Colors.amber,
                                  size: 30,
                                ),
                                SizedBox(
                                  width: size.width * 0.02,
                                ),
                                const Text("Confirmation"),
                              ],
                            ),
                            const Divider()
                          ],
                        ),
                        content: const Text(
                            "Voulez-vous vraiment vider votre panier ?"),
                        actions: [
                          TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: const Text(
                                "Annuler",
                              )),
                          TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                                AppRepository().clearCart();
                              },
                              child: const Text(
                                "Confirmer",
                                style: TextStyle(color: Colors.red),
                              )),
                        ],
                      );
                    });
              },
              icon: const Icon(
                Icons.cleaning_services_rounded,
              ))
        ],
      ),
      body: CartFrame(),
    );
  }
}
/*
const Text("Apply Coupon",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(
                      height: 16,
                    ),
                    Container(
                      width: size.width,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black12),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(12)),
                        color: Colors.white,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: size.width * 0.6,
                            child: TextFormField(
                              controller: _codeController,
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.all(8.0),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    borderSide: const BorderSide(
                                        color: Colors.transparent),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    borderSide: const BorderSide(
                                        color: Colors.transparent),
                                  ),
                                  hintText: "Code promo",
                                  hintStyle:
                                      const TextStyle(color: Colors.grey)),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              color: Color(0xFFF67952),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12)),
                            ),
                            child: const Text(
                              "Appliquer",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 40,
                    ),
                    const Text("Payment Detail",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(
                      height: 16,
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Order Amount",
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              color: Colors.grey),
                        ),
                        Text("132.000 Fcfa",
                            style: TextStyle(
                                fontWeight: FontWeight.w500, fontSize: 16))
                      ],
                    ),
                    const Divider(
                      color: Colors.black12,
                      height: 20,
                    ),
 */
