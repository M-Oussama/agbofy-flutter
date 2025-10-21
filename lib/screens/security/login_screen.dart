import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

import '../../constants.dart';
import '../../core/RouterGenerator.dart';
import '../../core/states_manages/blocs/login_bloc.dart';
import '../../core/states_manages/blocs/profile_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pwdController = TextEditingController();
  bool _obscureText = true;
  bool loading = false;

  GlobalKey<FormState> _formLoginKey = GlobalKey<FormState>();
//  @override
//   void initState() {
//     _emailController.text =  "0758018026";
//     _pwdController.text ="1234";
//     super.initState();
//   }
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: MultiBlocListener(
        listeners: [
          BlocListener<LoginBloc, LoginState>(
            listener: (context, state) {
              setState(() {
                loading = state is LoginLoading;
              });
              if (state is LoginSuccess) {
                BlocProvider.of<ProfileBloc>(context)
                    .add(LoadProfileDataEvent());
              }
              if (state is LoginFailure) {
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
              setState(() {
                loading = state is ProfileLoading;
              });

              if (state is ProfileSuccess) {
                Navigator.of(context).pushNamedAndRemoveUntil(
                    RouterGenerator.homeRoute, (route) => false);
              }
              if (state is ProfileError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.error),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
          ),
        ],
        child: SafeArea(
          child: Container(
            alignment: Alignment.center,
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Form(
              key: _formLoginKey,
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
                        "Connexion",
                        style:
                            Theme.of(context).textTheme.labelMedium!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                      ),
                    ),
                    Text(
                      "Clic, connect, shop ! 🛍️ Les bonnes affaires n'attendent que vous !",
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Text(
                      "Login",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Container(
                      margin: const EdgeInsets.all(2),
                      child: TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.text,
                        decoration: const InputDecoration(
                          hintText: "Email ou contact",
                          hintStyle: TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                        validator: (String? value) {
                          if (value!.isEmpty) {
                            return "Veuillez entrer votre email ou contact";
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Text(
                      "Mot de passe",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Container(
                      margin: const EdgeInsets.all(2),
                      child: TextFormField(
                        obscureText: _obscureText,
                        controller: _pwdController,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscureText = !_obscureText;
                              });
                            },
                            icon: _obscureText
                                ? const Icon(Icons.visibility_off)
                                : const Icon(Icons.visibility),
                          ),
                          hintText: "xxxxxxxxxx",
                          hintStyle: const TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                        validator: (String? value) {
                          if (value!.isEmpty) {
                            return "Veuillez entrer votre mot de passe";
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context)
                            .pushNamed(RouterGenerator.resetpasswordRoute);
                      },
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text("Mot de pass oublié ?",
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium!
                                .copyWith(color: primaryColor)),
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    GestureDetector(
                      onTap: () {
                        if (_formLoginKey.currentState!.validate()) {
                          dynamic payload = {
                            "login": _emailController.text,
                            "password": _pwdController.text,
                          };
                          BlocProvider.of<LoginBloc>(context)
                              .add(AuthEvent(payload));
                        } else {}
                      },
                      child: Container(
                        alignment: Alignment.center,
                        width: size.width,
                        decoration: const BoxDecoration(
                            color: primaryColor,
                            borderRadius:
                                BorderRadius.all(Radius.circular(14))),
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
                                "Connexion",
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
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
