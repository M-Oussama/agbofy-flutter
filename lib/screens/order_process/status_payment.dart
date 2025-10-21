import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '/models/screen_params/RegisterParams.dart';
import '../../core/extensions.dart';

import '../../constants.dart';
import '../../core/RouterGenerator.dart';

class StatusPayement extends StatefulWidget {
  dynamic payload;

  StatusPayement(this.payload, {super.key});

  @override
  State<StatusPayement> createState() => _StatusPayementState();
}

class _StatusPayementState extends State<StatusPayement> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Suivi de la commande",
        ),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding:
            const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0 * 0.5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.center,
              child: Container(
                margin: const EdgeInsets.all(10),
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                    color: secondaryColor.withOpacity(0.2),
                    borderRadius: const BorderRadius.all(Radius.circular(80))),
                padding: const EdgeInsets.all(6),
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                      color: secondaryColor.withOpacity(0.4),
                      borderRadius:
                          const BorderRadius.all(Radius.circular(50))),
                  padding: const EdgeInsets.all(6),
                  child: Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: secondaryColor.withOpacity(0.7),
                      borderRadius: const BorderRadius.all(Radius.circular(50)),
                    ),
                    padding: const EdgeInsets.all(8),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                          color: secondaryColor,
                          borderRadius: BorderRadius.all(Radius.circular(50))),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 30),
              decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12.withOpacity(0.05),
                      // Couleur de l'ombre
                      spreadRadius: 1,
                      // Distance de propagation de l'ombre
                      blurRadius: 1, // Rayon de flou de l'ombre
                      // offset: Offset(0, 2), // Décalage de l'ombre par rapport au conteneur
                    ),
                  ],
                  // border: Border.all(color: Colors.black12),
                  borderRadius: const BorderRadius.all(Radius.circular(12)),
                  color: Colors.white),
              child: Column(
                children: [
                  const Text("Commande enrégistrée",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(
                    height: 10,
                  ),
                  const Text(
                      "Votre commande a été enrégistrée avec succès. La boutique vérifiera son stock et vous receverez un OTP quand votre commande sera validée.",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.grey),
                          textAlign: TextAlign.center,
                          ),
                  const SizedBox(
                    height: 40,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Date",
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: Colors.grey)),
                      Text(
                          "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}",
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14))
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Méthode de payement",
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: Colors.grey)),
                      Text("${widget.payload["paymentMethode"]}",
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14))
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Téléphone",
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: Colors.grey)),
                      Text("${widget.payload["address"]["phone"]}",
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14))
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Text(
                          "Adresse",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text("${widget.payload["address"]["address"]}",
                            maxLines: 1,
                            textAlign: TextAlign.end,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 14)),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Total Articles",
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: Colors.grey)),
                      Text("${widget.payload["totalItems"]}",
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14))
                    ],
                  ),
                  const Divider(
                    height: 40,
                    color: Colors.black12,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Montant Total",
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: Colors.grey)),
                      Text("${widget.payload["totalAmount"]}".formatCurrency(),
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14))
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            const Text(
              "Pour faciliter vos prochains achats et le suivi de vos commandes, créez un compte",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 20,
            ),
            GestureDetector(
              onTap: () {
                Navigator.of(context).pushNamed(RouterGenerator.registerRoute,
                    arguments: RegisterParams(
                      email: widget.payload["address"]["email"],
                      phone: widget.payload["address"]["phone"],
                    ));
              },
              child: Container(
                width: size.width,
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  color: Color(0xFF5DCEFF),
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                child: const Text(
                  "Créer un compte",
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            const Row(
              children: [
                Expanded(
                  child: Divider(),
                  flex: 3,
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Ou"),
                    ],
                  ),
                ),
                Expanded(
                  child: Divider(),
                  flex: 3,
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            GestureDetector(
              onTap: () {
                Navigator.of(context).pushNamedAndRemoveUntil(
                    RouterGenerator.homeRoute, (route) => false);
              },
              child: Container(
                width: size.width,
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  color: secondaryColor,
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                child: const Text(
                  "Retour à la boutique",
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
