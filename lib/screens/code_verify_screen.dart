import 'package:flutter/material.dart';

import '../constants.dart';
import '../core/RouterGenerator.dart';

class CodeVerifyScreen extends StatefulWidget {
  const CodeVerifyScreen({super.key});

  @override
  State<CodeVerifyScreen> createState() => _CodeVerifyScreenState();
}

class _CodeVerifyScreenState extends State<CodeVerifyScreen> {
   List<TextEditingController> _controllers = List.generate(5, (index) => TextEditingController());

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        body: Container(
          margin: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                   const SizedBox(
                    height: 20,
                  ),
                  SizedBox(
                    child: Center(
                      child: Image.asset(
                        "assets/images/PlayOn.jpg",
                        height: size.height * 0.2,
                        width: size.height * 0.9,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      "OTP de verrification",
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                    ),
                  ),
                  Text(
                    "Enter your verification code we just sent on your email adress",
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall!
                        .copyWith(color: Colors.grey,fontSize: 14,),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                 
                   Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                5,
                (index) => SizedBox(
                  width: 50.0,
                  child: TextField(
                    controller: _controllers[index],
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    maxLength: 1,
                    onChanged: (value) {
                      if (value.isNotEmpty && index < _controllers.length - 1) {
                        FocusScope.of(context).nextFocus();
                      }
                    },
                    decoration: InputDecoration(
                      counterText: "", 
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: const BorderSide(color: Colors.black),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: const BorderSide(color: primaryColor),
                      ),
                    ),
                  ),
                ),
              ),
            ),
                  
                  const SizedBox(
                    height: 30,
                  ),
                  GestureDetector(
                    onTap: () {
                       Navigator.of(context)
                          .pushNamed(RouterGenerator.editpasswordRoute);
                        if (_controllers.every((controller) => controller.text.isNotEmpty)) {
                  // All fields are filled, proceed
                  String otp = _controllers.map((controller) => controller.text).join();
                  print("OTP submitted: $otp");
                } else {
                  // Fields are not all filled, show an error message
                  print("OTP Invalid");
                }
                    },
                    child: Container(
                      alignment: Alignment.center,
                      width: size.width,
                      decoration: const BoxDecoration(
                          color: primaryColor,
                          borderRadius:
                              BorderRadius.all(Radius.circular(14))),
                      padding: const EdgeInsets.all(10),
                      child: Text("Verifier",
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium!
                              .copyWith(color: Colors.white, fontSize: 16)),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  GestureDetector(
                    onTap: () {
                       Navigator.of(context)
                          .pushNamed(RouterGenerator.resetpasswordRoute);
              
                    },
                    child: Align(
                      alignment: Alignment.center,
                      child: RichText(
                        text: const TextSpan(
                          text: "Vous n'avez pas recu de code ? ",
                          style: TextStyle(color: Colors.black),
                          children: [
                            TextSpan(
                              text: "Demander a nouveau",
                              style: TextStyle(color: primaryColor),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
