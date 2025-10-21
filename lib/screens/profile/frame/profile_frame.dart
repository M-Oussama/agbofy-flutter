import 'package:flutter/material.dart';
import '/core/repositories/AppRepository.dart';

import '../../../core/RouterGenerator.dart';

class ProfileFrame extends StatefulWidget {
  const ProfileFrame({super.key});

  @override
  State<ProfileFrame> createState() => _ProfileFrameState();
}

class _ProfileFrameState extends State<ProfileFrame> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        children: [
          // user profile infos

          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.blueGrey.shade50,
                    child: Image.asset(
                      "assets/images/avatar.png",
                      height: 50,
                      width: 50,
                    )
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${AppRepository().user!["firstName"] ?? "Votre nom ici"}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Color(0xFF1D1E23),
                        ),
                      ),
                      Text(
                        "${AppRepository().user!["phone"] ?? ""}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.pushNamed(context, RouterGenerator.profileEditionRoute);
                      },
                      icon:   Icon(
                        Icons.mode_edit_outline_outlined,
                        color: Colors.blueGrey.shade300,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(
            height:30,
          ),
          const Row(
            children: [
              Text(
                "Mon tableau de bord",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),

          // menu mes paiements
          // Row(
          //   children: [
          //     Container(
          //       width: 50,
          //       height: 50,
          //       decoration: BoxDecoration(
          //         color: Colors.blue,
          //         borderRadius: BorderRadius.circular(100),
          //       ),
          //       child: const Icon(
          //         Icons.wallet,
          //         color: Colors.white,
          //       ),
          //     ),
          //     const SizedBox(
          //       width: 10,
          //     ),
          //     const Expanded(
          //       child: Text(
          //         "Mes paiements",
          //         style: TextStyle(
          //           fontWeight: FontWeight.w500,
          //           fontSize: 16,
          //           color: Color(0xFF1D1E23),
          //         ),
          //       ),
          //     ),
          //     IconButton(
          //         onPressed: () {},
          //         icon: const Icon(Icons.arrow_forward_ios_outlined))
          //   ],
          // ),
          
          const SizedBox(
            height: 20,
          ),
          // Mes commandes

          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: const Icon(
                  Icons.shopping_bag_outlined,
                  color: Colors.white,
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              const Expanded(
                child: Text(
                  "Mes commandes",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Color(0xFF1D1E23),
                  ),
                ),
              ),
              IconButton(
                  onPressed: () { 
                    Navigator.pushNamed(context, RouterGenerator.myOrdersRoute);
                  },
                  icon: const Icon(Icons.arrow_forward_ios_outlined))
            ],
          ),
          const SizedBox(
            height: 20,
          ),

          // Mes adresses

          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: const Icon(
                  Icons.location_on_outlined,
                  color: Colors.white,
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              const Expanded(
                child: Text(
                  "Mes adresses",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Color(0xFF1D1E23),
                  ),
                ),
              ),
              IconButton(
                  onPressed: () {
                    Navigator.pushNamed(context, RouterGenerator.myAdressRoute);
                  },
                  icon: const Icon(Icons.arrow_forward_ios_outlined))
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          // Confidentialité

          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.blueGrey.shade100,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: const Icon(
                  Icons.privacy_tip_outlined,
                  color: Colors.white,
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              const Expanded(
                child: Text(
                  "Confidentialité",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Color(0xFF1D1E23),
                  ),
                ),
              ),
              IconButton(
                  onPressed: () {
                    Navigator.pushNamed(context, RouterGenerator.confidentialityRoute);
                  },
                  icon: const Icon(Icons.arrow_forward_ios_outlined))
            ],
          ),

          const SizedBox(
            height: 40,
          ),
          const Row(
            children: [
              Text(
                "Mon compte",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),

          // red text button logout
          Row(
            children: [
              TextButton(
                onPressed: () {
                  //AppRepository().logout();

                  // Dialog confirm logout

                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Row(
                        children: [
                          // icon warnig amber
                          Icon(
                            Icons.warning_amber_rounded,
                            color: Colors.amber,
                            size: 30,
                          ),
                          Text("Déconnexion"),
                        ],
                      ),
                      content: const Text("Voulez-vous vraiment vous déconnecter ?"),
                      actionsAlignment: MainAxisAlignment.spaceBetween,
                      actionsPadding: const EdgeInsets.all(6.0).copyWith( 
                        left: 10,
                        right: 10,
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: const Text("Annuler", style: TextStyle(color: Colors.black),),
                        ),
                        TextButton( 
                          onPressed: () {
                            AppRepository().logOut();
                            // delete all screen and return home
                            Navigator.of(context).pushNamedAndRemoveUntil(
                                RouterGenerator.loginRoute, (route) => false);
                            
                          },
                          child: const Text("Confirmer", style: TextStyle(color: Colors.red),),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text(
                  "Se déconnecter",
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),


        ],
      ),
    );
  }
}
