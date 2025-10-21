import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../constants.dart';
import '../../core/RouterGenerator.dart';

class AccountDeletionScreen extends StatefulWidget {
  const AccountDeletionScreen({super.key});

  @override
  State<AccountDeletionScreen> createState() => _AccountDeletionScreenState();
}

class _AccountDeletionScreenState extends State<AccountDeletionScreen> {
  final TextEditingController _selectedOptionController =
      TextEditingController();
  final TextEditingController _recommandationController =
      TextEditingController();
  String? selectedOption;
  List<String> suggestions = [
    'Je ne souhaite plus utiliser cette application pour des raisons personnelles.',
    'J\'ai trouvé une alternative qui correspond mieux à mes attentes.',
    'Mes besoins d\'achat en ligne ont diminué',
    'J\'ai plusieurs comptes',
    'Probleme de securité ou de confidentialité',
    'Une autre raison'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Suppression du compte"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(defaultPadding * 2),
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Pourquoi supprimes tu ton compte ?",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                  color: Color(0xFF1D1E23),
                ),
              ),
              const Text(
                "Nous sommes desolé de te voir partir! Nous aimerons savoir pourquoi tu veux supprimer ton compte. Ces informations nous aideront a ameliorer l'application et a soutenir notre communauté.",
                style: TextStyle(
                  fontWeight: FontWeight.w200,
                  fontSize: 14,
                  color: Color(0xFF1D1E23),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedOption = '${suggestions[0]}';
                  });
                },
                child: Row(
                  children: [
                    Expanded(
                      flex: 6,
                      child: Text(
                        "${suggestions[0]}",
                        style: const TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          color: Color(0xFF1D1E23),
                        ),
                      ),
                    ),
                    const Spacer(),
                    Expanded(
                      child: Radio<String>(
                        activeColor: selectedOption == '${suggestions[0]}'
                            ? const Color(0xFFF67952)
                            : null,
                        value: '${suggestions[0]}',
                        groupValue: selectedOption,
                        onChanged: (String? value) {
                          setState(() {
                            selectedOption = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(
                height: 12,
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedOption = '${suggestions[1]}';
                  });
                },
                child: Row(
                  children: [
                    Expanded(
                      flex: 6,
                      child: Text(
                        "${suggestions[1]}",
                        style: const TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          color: Color(0xFF1D1E23),
                        ),
                      ),
                    ),
                    const Spacer(),
                    Expanded(
                      child: Radio<String>(
                        activeColor: selectedOption == '${suggestions[1]}'
                            ? const Color(0xFFF67952)
                            : null,
                        value: '${suggestions[1]}',
                        groupValue: selectedOption,
                        onChanged: (String? value) {
                          setState(() {
                            selectedOption = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(
                height: 12,
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedOption = '${suggestions[2]}';
                  });
                },
                child: Row(
                  children: [
                    Expanded(
                      flex: 7,
                      child: Text(
                        "${suggestions[2]}",
                        style: const TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          color: Color(0xFF1D1E23),
                        ),
                      ),
                    ),
                    const Spacer(),
                    Expanded(
                      child: Radio<String>(
                        activeColor: selectedOption == '${suggestions[2]}'
                            ? const Color(0xFFF67952)
                            : null,
                        value: '${suggestions[2]}',
                        groupValue: selectedOption,
                        onChanged: (String? value) {
                          setState(() {
                            selectedOption = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(
                height: 12,
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedOption = '${suggestions[3]}';
                  });
                },
                child: Row(
                  children: [
                    Expanded(
                      flex: 6,
                      child: Text(
                        "${suggestions[3]}",
                        style: const TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          color: Color(0xFF1D1E23),
                        ),
                      ),
                    ),
                    const Spacer(),
                    Expanded(
                      child: Radio<String>(
                        activeColor: selectedOption == '${suggestions[3]}'
                            ? const Color(0xFFF67952)
                            : null,
                        value: '${suggestions[3]}',
                        groupValue: selectedOption,
                        onChanged: (String? value) {
                          setState(() {
                            selectedOption = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(
                height: 12,
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedOption = '${suggestions[4]}';
                  });
                },
                child: Row(
                  children: [
                    Expanded(
                      flex: 6,
                      child: Text(
                        "${suggestions[4]}",
                        style: const TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          color: Color(0xFF1D1E23),
                        ),
                      ),
                    ),
                    const Spacer(),
                    Expanded(
                      child: Radio<String>(
                        activeColor: selectedOption == '${suggestions[4]}'
                            ? const Color(0xFFF67952)
                            : null,
                        value: '${suggestions[4]}',
                        groupValue: selectedOption,
                        onChanged: (String? value) {
                          setState(() {
                            selectedOption = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(
                height: 12,
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedOption = '${_selectedOptionController}';
                  });
                },
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          flex: 6,
                          child: Text(
                            "${suggestions[5]}",
                            style: const TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 16,
                              color: Color(0xFF1D1E23),
                            ),
                          ),
                        ),
                        const Spacer(),
                        Expanded(
                          child: Radio<String>(
                            activeColor:
                                selectedOption == '${_selectedOptionController}'
                                    ? const Color(0xFFF67952)
                                    : null,
                            value: '${_selectedOptionController}',
                            groupValue: selectedOption,
                            onChanged: (String? value) {
                              setState(() {
                                selectedOption = value;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    Visibility(
                      visible: selectedOption == '${_selectedOptionController}'
                          ? true
                          : false,
                      child: TextFormField(
                        maxLines: 3,
                        controller: _selectedOptionController,
                        decoration: const InputDecoration(
                            contentPadding: EdgeInsetsDirectional.all(16),
                            hintText: "Fournir autant de details possible"),
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                height: 100,
              ),
              const Text(
                "Recomandations",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                  color: Color(0xFF1D1E23),
                ),
              ),
              const Text(
                "Vos suggestions et commentaires nous sont précieux et nous aideront à améliorer notre service. Merci d'avance pour votre contribution.",
                style: TextStyle(
                  fontWeight: FontWeight.w200,
                  fontSize: 14,
                  color: Color(0xFF1D1E23),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              TextFormField(
                maxLines: 10,
                controller: _recommandationController,
                decoration: const InputDecoration(
                    contentPadding: EdgeInsetsDirectional.all(16),
                    hintText: "Recommandations...."),
              ),
              const SizedBox(
                height: 40,
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, RouterGenerator.warningRoute);
                  print("Choix : ${selectedOption.toString()}");
                  print("Recommandations: ${_recommandationController.text}");
                },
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
                  "Continuer",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
