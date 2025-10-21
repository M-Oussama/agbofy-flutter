import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../constants.dart';

class warningScreen extends StatefulWidget {
  const warningScreen({super.key});

  @override
  State<warningScreen> createState() => _warningScreenState();
}

class _warningScreenState extends State<warningScreen> {
   bool notice = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Suppression du compte"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(defaultPadding * 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Avertissement",
            style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 20,
                color: Color(0xFF1D1E23),
              ),
              ),

               const SizedBox(
              height: 30,
            ),
            Text("Merci de prendre le temps de lire attentivement ce qui suit :",
             style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 20,
                color: Color(0xFF1D1E23),
              ),),
            SizedBox(height: 20,),
            Text("Vous vous appretez a soumettre une demande afin que nous procedons a la fermeture definitive de votre compte et a la suppression de vos données. Une fois votre compte fermé , tous les produits et services auxquels vous avez acces via ce compte ne seront plus disponible pour vous,vous ne pourrez pas obtenir de rembourssement sur un article que vous avez acheté ou recu."),
          SizedBox(
            height: 20,
          ),
                            Text("Attention ! Si vous continuez avec cette demande , vous ne pourrez plus acceder aux produits et services associés a ce compte fermé. ",
            style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.w500,
                  ),),
                    SizedBox(
            height: 40,
          ),
           Row(
              children: [
                Checkbox(
                  activeColor: primaryColor,
                  value: notice,
                  onChanged: (value) {
                    setState(() {
                      notice = value!;
                    });
                  },
                ),
                Expanded(
                  flex: 7,
                  child: Text('je confirme que j\'ai pris connaissance des conséquences de cette action et que je souhaite définitivement supprimer mon compte. Je comprends que cette action est irréversible')),
              ],
            ),
          const SizedBox(
              height: 40,
            ),
            TextButton(
              onPressed: () { },
              style: ButtonStyle(
                  shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                          defaultBorderRadius), // Ajustez le rayon selon vos besoins
                    ),
                  ),
                  minimumSize: MaterialStateProperty.all(
                      Size(MediaQuery.of(context).size.width, 40)),
                  backgroundColor: MaterialStateColor.resolveWith(
                    (Set<MaterialState> states) {
                      return primaryColor; // Couleur orange pour le bouton
                    },
                  )),
              child: const Text(
                "Suprimer le compte",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
