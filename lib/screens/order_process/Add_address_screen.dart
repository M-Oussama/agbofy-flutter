import 'package:flutter/material.dart';
import '/core/repositories/AppRepository.dart';
import '/shared_components/address_choice_screen.dart';

import '../../constants.dart';
import '../../core/AppInit.dart';
import '../../core/RouterGenerator.dart';
import '../../models/location/LatLong.dart';

class AddAdressScreen extends StatefulWidget {
  const AddAdressScreen({super.key});

  @override
  State<AddAdressScreen> createState() => _AddAdressScreenState();
}

class _AddAdressScreenState extends State<AddAdressScreen> {
  final TextEditingController _adressController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _villeController = TextEditingController();

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  dynamic locateData;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    dynamic addressLocalSaving =
        AppInit.hiveSettingBox.get("$storageKey$storageAddressSuffix");

    if (addressLocalSaving != null) {
      _adressController.text = addressLocalSaving["address"];
      _phoneController.text = addressLocalSaving["phone"];
      _villeController.text = addressLocalSaving["city"];
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Ajouter une Adresse",
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 16.0,
            vertical: 16.0 * 0.5,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: size.height * 0.05,
              ),
              const Text("Où souhaitez-vous être livré ?",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(
                height: 20,
              ),
              Text(
                "Adresse",
                style: Theme.of(context)
                    .textTheme
                    .labelMedium!
                    .copyWith(fontWeight: FontWeight.w500, fontSize: 14),
              ),
              Container(
                margin: const EdgeInsets.all(2),
                child: TextFormField(
                  controller: _adressController,
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    hintText: "Cocody Cité CIE",
                    hintStyle: const TextStyle(
                      color: Colors.grey,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () async {
                        dynamic data = await Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => AddressChoiceScreen(),
                          ),
                        );

                        if (data != null) {
                          String state = data["locationInfo"]["state"];
                          if (state == null || state.isEmpty) {
                            state = data["locationInfo"]["city"];
                          }
                          setState(() {
                            locateData = data;
                            _adressController.text =
                                data["locationInfo"]["address"];
                            _villeController.text = state;
                          });

                          // print("data ===== >");
                          // print(data);
                          // print(data["label"]);
                          // print(data["value"]);
                          // print(data["locationInfo"]);
                          // print(data["locationInfo"]["latLong"]);
                          // print((data["locationInfo"]["latLong"] as LatLong) .latitude);
                          // print((data["locationInfo"]["latLong"] as LatLong) .longitude);
                          // print(data["locationInfo"]["address"]);
                          // print(data["locationInfo"]["postcode"]);
                          // print(data["locationInfo"]["city"]);
                          // print(data["locationInfo"]["state"]);
                          // print(data["locationInfo"]["country"]);
                          // print(data["locationInfo"]["country_code"]);
                        }
                      },
                      icon: const Icon(Icons.my_location_rounded),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Veuillez entrer votre adresse";
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Text(
                "Région/Ville",
                style: Theme.of(context)
                    .textTheme
                    .labelMedium!
                    .copyWith(fontWeight: FontWeight.w500, fontSize: 14),
              ),
              Container(
                margin: const EdgeInsets.all(2),
                child: TextFormField(
                  controller: _villeController,
                  keyboardType: TextInputType.text,
                  decoration: const InputDecoration(
                    hintText: "Bingerville",
                    hintStyle: TextStyle(color: Colors.grey),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Veuillez entrer votre ville";
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Text(
                "Numéro de Téléphone",
                style: Theme.of(context)
                    .textTheme
                    .labelMedium!
                    .copyWith(fontWeight: FontWeight.w500, fontSize: 14),
              ),
              Container(
                margin: const EdgeInsets.all(2),
                child: TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    hintText: "05 74 05 31 94",
                    hintStyle: TextStyle(color: Colors.grey),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Veuillez entrer votre numéro de téléphone";
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(
                height: 40,
              ),
              GestureDetector(
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    dynamic lon;
                    dynamic lat;
                    if (locateData != null) {
                      lon = (locateData["locationInfo"]["latLong"] as LatLong)
                          .latitude;
                      lat = (locateData["locationInfo"]["latLong"] as LatLong)
                          .longitude;

                      // print((data["locationInfo"]["latLong"] as LatLong) .latitude);
                      // print((data["locationInfo"]["latLong"] as LatLong) .longitude);
                    }

                    AppRepository().saveAddress(
                      _adressController.text,
                      _phoneController.text,
                      _villeController.text,
                      lon,
                      lat,
                    );

                    Navigator.of(context).pop();
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Veuillez remplir tous les champs"),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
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
}
