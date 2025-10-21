import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '/core/states_manages/blocs/profile_edition_bloc.dart';

import '../../constants.dart';
import '../../core/RouterGenerator.dart';
import '../../core/repositories/AppRepository.dart';
import '../../core/states_manages/blocs/profile_bloc.dart';

class ProfileEditionScreen extends StatefulWidget {
  const ProfileEditionScreen({super.key});

  @override
  State<ProfileEditionScreen> createState() => _ProfileEditionScreenState();
}

class _ProfileEditionScreenState extends State<ProfileEditionScreen> {
  TextEditingController _firstNameController = TextEditingController();
  TextEditingController _lastNameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _phoneController = TextEditingController();

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool loading = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _firstNameController.text = AppRepository().user!["firstName"] ?? "";
    _lastNameController.text = AppRepository().user!["lastName"] ?? "";
    _emailController.text = AppRepository().user!["email"] ?? "";
    _phoneController.text = AppRepository().user!["phone"] ?? "";
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Editer mon profil",
        ),
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<ProfileEditionBloc, ProfileEditionState>(
            listener: (context, state) {
              setState(() {
                loading = state is ProfileEditionLoading;
              });
              if (state is ProfileEditionSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Profil mis à jour avec succès"),
                    backgroundColor: Colors.green,
                  ),
                );

                BlocProvider.of<ProfileBloc>(context)
                    .add(LoadProfileDataEvent());
              }
              if (state is ProfileEditionError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.error),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
          ),
          BlocListener<ProfileBloc, ProfileState>(
            listener: (context, state) {
              // TODO: implement listener
            },
          ),
        ],
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Form(
              key: _formKey,
              child: Column(
                children: [

                     const SizedBox(
                    height: 30,
                  ),
                  Text(
                    "${AppRepository().user!["firstName"] ?? "Votre nom"}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Color(0xFF1D1E23),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    "${AppRepository().user!["phone"] ?? ""}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  TextFormField(
                    controller: _lastNameController,
                    decoration: InputDecoration(
                      labelText: "Nom",
                      hintText: "Entrez votre nom",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    controller: _firstNameController,
                    decoration: InputDecoration(
                      labelText: "Prenom",
                      hintText: "Entrez votre prenom",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: "Email",
                      hintText: "Entrez votre email",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    enabled: false,
                    controller: _phoneController,
                    decoration: InputDecoration(
                      labelText: "Telephone",
                      hintText: "Entrez votre telephone",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  GestureDetector(
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        dynamic payload = {
                          "firstName": _firstNameController.text,
                          "lastName": _lastNameController.text,
                          "email": _emailController.text,
                          "phone": _phoneController.text,
                        };
                        // update profile

                        BlocProvider.of<ProfileEditionBloc>(context)
                            .add(ProfileEditionInfos(payload));
                      } else {}
                    },
                    child: Container(
                      alignment: Alignment.center,
                      width: size.width,
                      decoration: const BoxDecoration(
                          color: primaryColor,
                          borderRadius: BorderRadius.all(Radius.circular(14))),
                      padding: const EdgeInsets.all(10),
                      child: loading
                          ? const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            )
                          : Text(
                              "Enregistrer",
                              style: Theme.of(context)
                                  .textTheme
                                  .labelMedium!
                                  .copyWith(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: Colors.white),
                            ),
                    ),
                  ),
                  Divider(
                    height: 40,
                  ),
                  Row(
                    children: [
                      // warning amber icon
                      const Icon(
                        Icons.warning_amber_rounded,
                        color: Colors.amber,
                        size: 30,
                      ),
                      TextButton(
                        onPressed: () {
                          //AppRepository().logout();
                          Navigator.pushNamed(
                            context,
                            RouterGenerator.accountDeletionRoute,
                          );
                        },
                        child: const Text(
                          "Supprimer mon compte",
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
            ),
          ),
        ),
      ),
    );
  }
}
