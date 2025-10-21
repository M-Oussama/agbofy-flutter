import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import '/core/extensions.dart';

import '../constants.dart';

class OrderItem extends StatelessWidget {
  dynamic order;

  OrderItem({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(
            children: [
              // image
              Container(
                height: 96.0,
                width: 96.0,
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: Colors.blueGrey.shade50,
                  borderRadius: BorderRadius.circular(10),
                  image:(order["articlesCartList"]as List<dynamic>).length > 0
                   ? DecorationImage(
                    image: NetworkImage(
                        "${(order["articlesCartList"] as List<dynamic>)[0]["articleImage"][0]}"
                       ),
                    fit: BoxFit.cover,
                  )
                  : DecorationImage( 
                            image: AssetImage('assets/images/placeholder.png'),
                            fit: BoxFit.cover,
                          ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // titre
                    Text(
                      "${(order["articlesCartList"] as List<dynamic>)[0]["articleName"]["fr"]}",
                      maxLines: 2,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    // date
                    Text(
                      "${(order["articlesCartList"] as List<dynamic>).length} article(s)",
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // prix
                const Text(
                  "ID commande",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                // status
                Text(
                  "#${order["kindUUID"].toString().split("-")[0].toUpperCase()}",
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Total commande",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  "${(order["articlesCartList"] as List<dynamic>).fold(0, (previousValue, element) => previousValue + (element["totalPrice"] as int))}"
                      .formatCurrency(),
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // prix
                const Text(
                  "Status",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                // status
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "${orderStatus[order["status"] as String] ?? "En attente"}",
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider()
        ],
      ),
    );
  }
}
