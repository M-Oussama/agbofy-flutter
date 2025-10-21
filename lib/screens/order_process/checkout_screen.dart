import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';
import '../../core/states_manages/blocs/checkout_bloc.dart';

import '../../constants.dart';
import '../../core/AppInit.dart';
import '../../core/RouterGenerator.dart';
import '../../core/repositories/AppRepository.dart';
import '../../models/cart.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String? selectedPaymentOption = "CASH";

  dynamic address;
  bool _addressError = false;
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Confirmation de la commande",
        ),
      ),
      body: BlocListener<CheckoutBloc, CheckoutState>(
        listener: (context, state) {
          setState(() {
            _loading = state is CheckoutLoading;
          });

          if (state is CheckoutLoaded) {
            dynamic data = {
              "address": address,
              "paymentMethode": selectedPaymentOption ?? "CASH",
              "cart": AppRepository().carts,
              "totalItems": AppRepository().carts.fold(
                    0,
                    (previousValue, element) =>
                        previousValue + element.quantity,
                  ),
              "totalAmount": AppRepository().carts.fold(
                    0,
                    (previousValue, element) =>
                        previousValue +
                        ((element.article.price ?? 0) * element.quantity),
                  ),
              "response": state.response
            };
            AppRepository().clearCart();
            Navigator.of(context).pushReplacementNamed(
                RouterGenerator.statuspaymentRoute,
                arguments: data);
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
              horizontal: 16.0, vertical: 16.0 * 0.5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 40,
              ),
              const Text("Adresse",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(
                height: 16,
              ),
              ValueListenableBuilder<Box>(
                  valueListenable: AppInit.hiveSettingBox
                      .listenable(keys: ["$storageKey$storageAddressSuffix"]),
                  builder: (context, box, widget) {
                    address = box.get("$storageKey$storageAddressSuffix");

                    return _addressWidget(size);
                  }),
              const SizedBox(
                height: 40,
              ),
              const Text("Mode de paiement",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(
                height: 16,
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedPaymentOption = 'CASH';
                  });
                },
                child: Row(
                  children: [
                    Image.asset(
                      "assets/images/cashh.png",
                      height: 30,
                      width: 30,
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    Text(
                      "Cash a la livraison",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: selectedPaymentOption == 'CASH'
                            ? primaryColor
                            : Colors.grey,
                      ),
                    ),
                    const Spacer(),
                    Radio<String>(
                      activeColor:
                          selectedPaymentOption == 'CASH' ? primaryColor : null,
                      value: 'CASH',
                      groupValue: selectedPaymentOption,
                      onChanged: (String? value) {
                        setState(() {
                          selectedPaymentOption = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 40,
              ),
              SizedBox(
                height: size.height * 0.05,
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _addressError = false;
                  });
                  if (address == null) {
                    setState(() {
                      _addressError = true;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                      content: Text("Veuillez ajouter une adresse"),
                    ));
                    return;
                  } else {
                    List<Cart> cart = AppRepository().carts;
                    dynamic paymentOption = {
                      "paymentMethode": selectedPaymentOption ?? "CASH",
                      "address": address,
                      "articles": cart
                          .map((e) => {
                                "articleId": e.article.id,
                                "quantity": e.quantity
                              })
                          .toList(),
                    };

                    BlocProvider.of<CheckoutBloc>(context)
                        .add(SendCheckoutData(paymentOption));
                  }
                },
                child: Container(
                  width: size.width,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _loading ? Colors.grey.shade200 : primaryColor,
                    borderRadius: const BorderRadius.all(Radius.circular(12)),
                  ),
                  child: _loading
                      ? const Row( 
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            ),
                          ],
                        )
                      : const Text(
                          "Valider ma commande",
                          style: TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _addressWidget(Size size) {
    if (address != null) {
      return Column(
        children: [
          Container(
            width: size.width,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black12),
              borderRadius: const BorderRadius.all(Radius.circular(12)),
              color: Colors.white,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${address["address"]}",
                  style: const TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 16,
                      color: Colors.black87),
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  "${address["phone"]}",
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          GestureDetector(
            onTap: () async {
              await Navigator.of(context).pushNamed(
                RouterGenerator.addadressRoute,
              );
              setState(() {
                address = AppInit.hiveSettingBox
                    .get("$storageKey$storageAddressSuffix");
              });
            },
            child: const Align(
              alignment: Alignment.centerRight,
              child: Text(
                "Changer l'adresse",
                style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                    color: Color(0xFFF67952)),
              ),
            ),
          ),
        ],
      );
    } else {
      return InkWell(
        onTap: () {
          Navigator.of(context).pushNamed(RouterGenerator.addadressRoute);
        },
        child: Container(
          width: size.width,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black12),
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            color: _addressError ? Colors.red : Colors.white,
          ),
          child: const Column(
            children: [Text("Ajouter votre adresse")],
          ),
        ),
      );
    }
  }
}

/*
const Text("Frais de Livraison",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(
                height: 16,
              ),
              Container(
                 width: size.width,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black12),
                  borderRadius: const BorderRadius.all(Radius.circular(12)),
                  color: Colors.white,
                ),
                child: const Text("1500 Cfa",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16,color: Colors.grey)),
              ),

 GestureDetector(
                onTap: () {
                  setState(() {
                    selectedPaymentOption = 'creditCard';
                  });
                },
                child: Row(
                  children: [
                    Image.asset(
                      "assets/images/Mastercard-Logo.png",
                      height: 30,
                      width: 30,
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                     Text(
                      "Carte de Credit",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: selectedPaymentOption == 'creditCard' ? const Color(0xFFF67952): Colors.grey,
                      ),
                    ),
                    const Spacer(),
                    Radio<String>(
                      activeColor: selectedPaymentOption == 'creditCard' ? const Color(0xFFF67952) : null,
                      value: 'creditCard',
                      groupValue: selectedPaymentOption,
                      onChanged: (String? value) {
                        setState(() {
                          selectedPaymentOption = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedPaymentOption = 'mtnMoney';
                  });
                },
                child: Row(
                  children: [
                    Image.asset(
                      "assets/images/mtn.png",
                      height: 30,
                      width: 30,
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                     Text(
                      "MTN Money",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color:selectedPaymentOption == 'mtnMoney' ? const Color(0xFFF67952) :  Colors.grey,
                      ),
                    ),
                    const Spacer(),
                    Radio<String>(
                      activeColor: selectedPaymentOption == 'mtnMoney' ? const Color(0xFFF67952) : null,
                      value: 'mtnMoney',
                      groupValue: selectedPaymentOption,
                      onChanged: (String? value) {
                        setState(() {
                          selectedPaymentOption = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedPaymentOption = 'orangeMoney';
                  });
                },
                child: Row(
                  children: [
                    Image.asset(
                      "assets/images/orange.png",
                      height: 30,
                      width: 30,
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                     Text(
                      "Orange Money",
                      style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: selectedPaymentOption == 'orangeMoney' ? const Color(0xFFF67952) : Colors.grey),
                    ),
                    const Spacer(),
                    Radio<String>(
                      activeColor: selectedPaymentOption == 'orangeMoney' ? const Color(0xFFF67952) : null,
                      value: 'orangeMoney',
                      groupValue: selectedPaymentOption,
                      onChanged: (String? value) {
                        setState(() {
                          selectedPaymentOption = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
   Container(
                  width: size.width,
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Color.fromARGB(255, 2, 25, 36),
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Carte de Credit",
                            style: TextStyle(color: Colors.white),
                            textAlign: TextAlign.center,
                          ),
                           Text(
                            "06/24",
                            style: TextStyle(color: Colors.white),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 22,
                      ),
                      const Text(
                        "xxx xxxxxx xxxxxx",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(
                        height: 6,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Askip Mia",
                            style: TextStyle(color: Colors.white),
                            textAlign: TextAlign.center,
                          ),
                          Image.asset(
                            "assets/images/Mastercard-Logo.png",
                            height: 20,
                            width: 30,
                          )
                        ],
                      ),
                    ],
                  )),
                  const SizedBox(
                      height: 10,
                    ),
                     GestureDetector(
                      onTap: () {
                         Navigator.of(context)
                          .pushNamed(RouterGenerator.addcardRoute);
                      },
                      child: const Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          "Ajouter une carte",
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                              color: Color(0xFFF67952)),
                        ),
                      ),
                    ),

 */
