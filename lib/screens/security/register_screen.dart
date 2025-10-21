import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

import '../../constants.dart';
import '../../core/RouterGenerator.dart';
import '../../core/states_manages/blocs/profile_bloc.dart';
import '../../core/states_manages/blocs/registration_bloc.dart';
import '../../models/screen_params/RegisterParams.dart';

class RegisterScreen extends StatefulWidget {
  RegisterParams? params;

  RegisterScreen({super.key, this.params});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pwdController = TextEditingController();

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool loading = false;
  bool _obscureText = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    if (widget.params != null) {
      _phoneController.text = widget.params?.phone ?? "";
      _emailController.text = widget.params?.email ?? "";
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return MultiBlocListener(
      listeners: [
        BlocListener<ProfileBloc, ProfileState>(
          listener: (context, state) {
            setState(() {
              loading = state is ProfileLoading;
            });

            if (state is ProfileSuccess) {
              Navigator.pushNamedAndRemoveUntil(
                  context, RouterGenerator.homeRoute, (route) => false);
            }
            if (state is ProfileError) {
              showErrorMessage(context, state.error);
            }
          },
        ),
        BlocListener<RegistrationBloc, RegistrationState>(
          listener: (context, state) {
            setState(() {
              loading = state is RegistrationLoading;
            });

            if (state is RegistrationSuccess) {
              BlocProvider.of<ProfileBloc>(context).add(LoadProfileDataEvent());
            }

            if (state is RegistrationError) {
              showErrorMessage(context, state.error);
            }
          },
        ),
      ],
      child: Scaffold(
        body: SafeArea(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                    horizontal: size.width > 500 ? 100 : 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    SizedBox(
                      child: Center(
                        child: Lottie.asset(
                          "assets/animations/Girlrating.zip",
                          width: size.height * 0.3,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Text(
                        "Choisir un mot de passe",
                        style:
                            Theme.of(context).textTheme.labelMedium!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                      ),
                    ),
                    Text(
                      "Terminer la configuration de votre compte et béneficier de nos services",
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Text(
                      "Nom",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Container(
                      margin: const EdgeInsets.all(2),
                      child: TextFormField(
                        controller: _nameController,
                        keyboardType: TextInputType.text,
                        decoration: const InputDecoration(
                          hintText: "Jhon Doe",
                          hintStyle: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Text(
                      "Téléphone *",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 16),
                    ),
                    
                    Container(
                      margin: const EdgeInsets.all(2),
                      child: TextFormField(
                        enabled: widget.params?.phone == null ||
                            (widget.params?.phone ?? "").isEmpty,
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        inputFormatters: [LengthLimitingTextInputFormatter(10)], 
                        decoration: const InputDecoration(
                          hintText: "07 07 00 00 00",
                          hintStyle: TextStyle(color: Colors.grey),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer votre numéro de téléphone';
                          }
                          return null;
                        },
                      ),
                    ),
                    
                    const SizedBox(
                      height: 30,
                    ),
                    Text(
                      "Mot de Passe *",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Container(
                      margin: const EdgeInsets.all(2),
                      child: TextFormField(
                        controller: _pwdController,
                        obscureText: _obscureText,
                        keyboardType: TextInputType.text,
                        decoration:   InputDecoration(
                          hintText: "xxxxxxxxxx",
                          hintStyle: TextStyle(
                            color: Colors.grey,
                          ),
                          suffixIcon: IconButton(
                            onPressed: (){
                              setState(() {
                                _obscureText = !_obscureText;
                              });
                            },
                            icon: _obscureText ? Icon(Icons.visibility_off) : Icon(Icons.visibility),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer votre mot de pass';
                          }
                          if (value.length < 4) {
                            return 'Le mot de pass doit contenir au moins 6 caractères';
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
                          // Navigator.pushNamed(context, RouterGenerator.routeLogin);
                          dynamic payload = {
                            "firstName": _nameController.text,
                            "phone": _phoneController.text,
                            "email": _emailController.text,
                            "password": _pwdController.text,
                          };

                          BlocProvider.of<RegistrationBloc>(context)
                              .add(SendRegistrationDataEvent(payload: payload));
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
                        alignment: Alignment.center,
                        width: size.width,
                        decoration: BoxDecoration(
                            color:
                                loading ? Colors.grey.shade200 : primaryColor,
                            borderRadius:
                                const BorderRadius.all(Radius.circular(14))),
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
                            : Text("Continuer",
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium!
                                    .copyWith(
                                        color: Colors.white, fontSize: 16)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void showErrorMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }
}
