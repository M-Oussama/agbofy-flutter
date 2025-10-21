import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../constants.dart';

class ConfidentialityScreen extends StatefulWidget {
  const ConfidentialityScreen({super.key});

  @override
  State<ConfidentialityScreen> createState() => _ConfidentialityScreenState();
}

class _ConfidentialityScreenState extends State<ConfidentialityScreen> {
  // bool loading = false;
  String? selectedOption;
  List<String> suggestions = [
    'Je ne souhaite plus utiliser cette application pour des raisons personnelles.',
    'J\'ai trouvé une alternative qui correspond mieux à mes attentes.',
    'Mes besoins d\'achat en ligne ont diminué',
    'J\'ai plusieurs compte',
    'Probleme de securité ou de confidentialité',
    'Une autre raison'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Confidentialité"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(defaultPadding * 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
       children: [
         const Padding(
           padding: EdgeInsets.symmetric(vertical:10),
           child: Text(
                  "1. Informations Personnelles",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Color(0xFF1D1E23),
                  ),
                ),
         ),
         const Text(
                "Lorsque vous utilisez l'Application, nous pouvons recueillir des informations personnelles vous concernant, telles que votre nom, votre adresse e-mail, votre adresse de livraison, vos informations de paiement, etc. Ces informations sont nécessaires pour traiter vos commandes et vous offrir une expérience personnalisée.",
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: Color(0xFF1D1E23),
                ),
              ),
              const SizedBox(
                height: 20,
              ),

              const Padding(
           padding: EdgeInsets.symmetric(vertical:10),
           child: Text(
                  "2. Informations Non Personnelles",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Color(0xFF1D1E23),
                  ),
                ),
         ),
         const Text(
                "Nous pouvons également collecter des informations non personnelles, telles que des données agrégées sur l'utilisation de l'Application, des préférences d'achat, des informations démographiques, etc. Ces informations sont utilisées pour améliorer notre service et personnaliser votre expérience utilisateur.",
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: Color(0xFF1D1E23),
                ),
              ),
              const SizedBox(
                height: 20,
              ),

               const Padding(
           padding: EdgeInsets.symmetric(vertical:10),
           child: Text(
                  "3. Utilisation des Informations",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Color(0xFF1D1E23),
                  ),
                ),
         ),
         const Text(
                "Nous utilisons les informations que nous collectons pour :",
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: Color(0xFF1D1E23),
                ),
              ),
              ListItem("Traiter vos commandes et fournir les produits ou services demandés."),
              ListItem("Personnaliser votre expérience utilisateur et améliorer notre service."),
              ListItem("Vous informer sur des offres spéciales, promotions et nouveautés, si vous avez donné votre consentement."),
              ListItem("Répondre à vos questions, commentaires ou préoccupations."),
  
              const SizedBox(
                height: 20,
              ),
                 const Padding(
           padding: EdgeInsets.symmetric(vertical:10),
           child: Text(
                  "4. Protection des informations",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Color(0xFF1D1E23),
                  ),
                ),
         ),
         const Text(
                "Nous prenons des mesures de sécurité raisonnables pour protéger vos informations personnelles contre la perte, l'accès non autorisé, la divulgation, l'altération ou la destruction. Cependant, aucune méthode de transmission sur Internet ni méthode de stockage électronique n'est totalement sûre.",
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: Color(0xFF1D1E23),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
                 const Padding(
           padding: EdgeInsets.symmetric(vertical:10),
           child: Text(
                  "5. Partage des Informations",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Color(0xFF1D1E23),
                  ),
                ),
         ),
         const Text(
                "Nous ne vendons ni ne louons vos informations personnelles à des tiers sans votre consentement. Nous pouvons partager vos informations avec des tiers dans les cas suivants :",
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: Color(0xFF1D1E23),
                ),
              ),
              ListItem("Avec des fournisseurs de services tiers pour faciliter les transactions et améliorer nos services."),
              ListItem("Conformément à la loi ou pour répondre à des demandes gouvernementales."),
               const SizedBox(
                height: 20,
              ),
                 const Padding(
           padding: EdgeInsets.symmetric(vertical:10),
           child: Text(
                  "6. Vos Choix",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Color(0xFF1D1E23),
                  ),
                ),
         ),
         const Text(
                "Vous pouvez choisir de ne pas fournir certaines informations personnelles, mais cela peut affecter votre utilisation de l'Application. Vous pouvez également ajuster vos préférences de communication à tout moment en modifiant les paramètres de votre compte.",
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: Color(0xFF1D1E23),
                ),
              ),
               const SizedBox(
                height: 20,
              ),
                 const Padding(
           padding: EdgeInsets.symmetric(vertical:10),
           child: Text(
                  "7. Contact",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Color(0xFF1D1E23),
                  ),
                ),
         ),
         RichText(
  text: const TextSpan(
    style: TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 16,
      color: Color(0xFF1D1E23),
    ),
    children: [
      TextSpan(
        text: "Si vous avez des questions concernant cette politique de confidentialité, veuillez nous contacter à ",
      ),
      TextSpan(
        text: "agbofy@email.com",
        style: TextStyle(
          color: Colors.blue,
        ),
      ),
      TextSpan(
        text: ".",
      ),
    ],
  ),
  ),

       ],
        ),
      ),
    );
  }
}

Widget ListItem(String text) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(width: 8.0), // Espace pour la puce
      const Text("•", style: TextStyle(fontSize: 16, color: Color(0xFF1D1E23))),
      const SizedBox(width: 8.0), // Espace entre la puce et le texte
      Flexible(
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 16,
            color: Color(0xFF1D1E23),
          ),
        ),
      ),
    ],
  );
}