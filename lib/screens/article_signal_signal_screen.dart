import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../constants.dart';
import '../core/RouterGenerator.dart';

class ArticleSignalScreen extends StatefulWidget {
  const ArticleSignalScreen({super.key});

  @override
  State<ArticleSignalScreen> createState() => _ArticleSignalScreenState();
}

class _ArticleSignalScreenState extends State<ArticleSignalScreen> {
  final TextEditingController _dateAchatController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _referenceController = TextEditingController();
  String? selectedActionOption;
   DateTime selectedDate = DateTime.now();
  Future<void> _selectDate(BuildContext context, TextEditingController controller) async {
  final DateTime? picked = await showDatePicker(
    context: context,
    initialDate: selectedDate,
    firstDate: DateTime(2024),
    lastDate: DateTime(2101),
  );
  if (picked != null && picked != selectedDate) {
     setState(() {
        selectedDate = picked;
        controller.text = "${picked.day}/${picked.month}/${picked.year}";
      });
  }
}
 
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        backgroundColor: bgColor,
         appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.black), 
          centerTitle: true,
          title: const Text("Signaler un article",style: TextStyle(color: Colors.black)),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
              horizontal: 16.0, vertical: 16.0 * 0.5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               SizedBox(
                height: size.height*0.05,
              ),
              const Text("Information sur l'article :",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16,color: primaryColor)),
              const SizedBox(
                height: 40,
              ),
               Text(
                    "Date d'achat",
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium!
                        .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Container(
                    margin: const EdgeInsets.all(2),
                    child: TextFormField(
                      onTap: () => _selectDate(context,_dateAchatController),
                      controller: _dateAchatController, 
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        contentPadding: const EdgeInsets.all(8.0),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: primaryColor, width: 1),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: Colors.black12),
                        ),
                        hintText: "23/12/23",
                        hintStyle: const TextStyle(color: Colors.grey)
                      ),
                    ),
                  ),
                   const SizedBox(
                height: 40,
              ),Text(
                    "Nom ou description de l'article",
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium!
                        .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Container(
                    margin: const EdgeInsets.all(2),
                    child: TextFormField(
                      controller: _descriptionController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        contentPadding: const EdgeInsets.all(8.0),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: primaryColor, width: 1),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: Colors.black12),
                        ),
                        hintText: "Chaussure",
                        hintStyle: const TextStyle(color: Colors.grey)
                      ),
                    ),
                  ),
                   const SizedBox(
                height: 40,
              ),
               Text(
                    "Numéro de référence de l'article",
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium!
                        .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Container(
                    margin: const EdgeInsets.all(2),
                    child: TextFormField(
                      controller: _referenceController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        contentPadding: const EdgeInsets.all(8.0),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: primaryColor, width: 1),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: Colors.black12),
                        ),
                        hintText: "4457 8865 3667889",
                        hintStyle: const TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
                  const SizedBox(
                height: 40,
              ),
              const Text("Nature de la plainte :",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16,color: primaryColor)),
              const SizedBox(
                height: 40,
              ),
               Text(
                    "Donner une description détaillée de la plainte",
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium!
                        .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
               Text(
                    "(exemple: article défectueux, non conforme à la description, etc.)",
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium!
                        .copyWith(fontWeight: FontWeight.bold, fontSize: 12,color: Colors.grey),
                  ),

                  Container(
                    margin: const EdgeInsets.all(2),
                    child: TextFormField(
                      maxLines: 5,
                      controller: _descriptionController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        contentPadding: const EdgeInsets.all(8.0),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: primaryColor, width: 1),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: Colors.black12),
                        ),
                        hintText: "Description",
                        hintStyle: const TextStyle(color: Colors.grey)
                      ),
                    ),
                  ),
                   const SizedBox(
                height: 40,
              ),
            const Text("Action souhaitée :",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16,color: primaryColor)),
              const SizedBox(
                height: 40,
              ),
               GestureDetector(
                onTap: () {
                  setState(() {
                    selectedActionOption = 'remboursement';
                  });
                },
                child: Row(
                  children: [
                     Text(
                      "Remboursement",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: selectedActionOption == 'remboursement' ? const Color(0xFFF67952): null,
                      ),
                    ),
                    const Spacer(),
                    Radio<String>(
                      activeColor: selectedActionOption == 'remboursement' ? const Color(0xFFF67952) : null,
                      value: 'remboursement',
                      groupValue: selectedActionOption,
                      onChanged: (String? value) {
                        setState(() {
                          selectedActionOption = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedActionOption = 'echange';
                  });
                },
                child: Row(
                  children: [
                     Text(
                      "Échange d'article",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: selectedActionOption == 'echange' ? const Color(0xFFF67952): null,
                      ),
                    ),
                    const Spacer(),
                    Radio<String>(
                      activeColor: selectedActionOption == 'echange' ? const Color(0xFFF67952) : null,
                      value: 'echange',
                      groupValue: selectedActionOption,
                      onChanged: (String? value) {
                        setState(() {
                          selectedActionOption = value;
                        });
                      },
                    ),
                  ],
                ),
              ),GestureDetector(
                onTap: () {
                  setState(() {
                    selectedActionOption = 'reparation';
                  });
                },
                child: Row(
                  children: [
                     Text(
                      "Réparation",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: selectedActionOption == 'reparation' ? const Color(0xFFF67952): null,
                      ),
                    ),
                    const Spacer(),
                    Radio<String>(
                      activeColor: selectedActionOption == 'reparation' ? const Color(0xFFF67952) : null,
                      value: 'reparation',
                      groupValue: selectedActionOption,
                      onChanged: (String? value) {
                        setState(() {
                          selectedActionOption = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
                   SizedBox(
                height: size.height*0.1,
              ),
              GestureDetector(
                 onTap: () {
                   Navigator.of(context)
                          .pushNamed(RouterGenerator.checkoutRoute);
                },
                child: Container(
                  width: size.width,
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                    color: Color(0xFFF67952),
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  child: const Text(
                    "Enregistrer",
                    style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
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
}
