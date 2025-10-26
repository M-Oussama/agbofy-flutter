import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/router_generator.dart';
import '../core/state_manager/bloc/authentification_bloc.dart';
import '../core/utils.dart';
import '../theme/app_theme.dart';
import '../widgets/app_button.dart';
import '../widgets/app_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool isLoading = false;

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    _emailController.text = "nina@gmail.com";
    _passwordController.text = "azerty";
    super.initState();
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      BlocProvider.of<AuthentificationBloc>(context).add(
        SubmitLoginShopEvent(
          login: _emailController.text,
          password: StringUtil.hashValue(_passwordController.text.toString()),
          rememberMe: true,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundWhite,
      floatingActionButton: FloatingActionButton(
        onPressed: _handleLogin,
        backgroundColor: Colors.red,
        child: const Icon(Icons.bug_report, color: Colors.white),
      ),
      body: BlocListener<AuthentificationBloc, AuthentificationState>(
        listener: (context, state) {
          setState(() {
            isLoading = state is AuthLoading;
          });
          if (state is LoginSuccess) {
            Navigator.pushReplacementNamed(
                context, RouterGenerator.listeShopCustomer);
          }
          if (state is LoginFailed) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppTheme.error,
              ),
            );
          }
        },
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(AppTheme.spacingLarge),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppTheme.spacingXLarge),
                    // Logo & Title
                    Center(
                      child: Column(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              gradient: AppTheme.primaryGradient,
                              borderRadius:
                                  BorderRadius.circular(AppTheme.radiusXLarge),
                              boxShadow: AppTheme.primaryShadow,
                            ),
                            child: const Icon(
                              Icons.store,
                              color: Colors.white,
                              size: 40,
                            ),
                          ),
                          const SizedBox(height: AppTheme.spacingLarge),
                          Text(
                            'Agbofy Vendor',
                            style: AppTheme.headingLarge,
                          ),
                          const SizedBox(height: AppTheme.spacingSmall),
                          Text(
                            'Bienvenue! Connectez-vous à votre compte',
                            style: AppTheme.bodyLarge.copyWith(
                              color: AppTheme.textSecondary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 48),
                    // Email Input
                    AppTextFieldWithIcon(
                      label: 'Email',
                      hint: 'votre@email.com',
                      controller: _emailController,
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return "Veuillez entrer votre email";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppTheme.spacingMedium + 4),
                    // Password Input
                    AppPasswordField(
                      label: 'Mot de passe',
                      controller: _passwordController,
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return "Veuillez entrer votre mot de passe";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppTheme.spacingXLarge),
                    // Login Button
                    AppButton(
                      text: 'Se connecter',
                      onPressed: _handleLogin,
                      isLoading: isLoading,
                    ),
                    const SizedBox(height: AppTheme.spacingMedium),
                    // Forgot Password Link
                    Center(
                      child: TextButton(
                        onPressed: () {
                          Navigator.of(context)
                              .pushNamed(RouterGenerator.forgotPasswordRoute);
                        },
                        child: Text(
                          'Mot de passe oublié?',
                          style: AppTheme.bodyLarge.copyWith(
                            color: AppTheme.primaryOrange,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppTheme.spacingLarge),
                    // Divider
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 1,
                            color: AppTheme.borderGrey,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppTheme.spacingMedium),
                          child: Text(
                            'Ou',
                            style: AppTheme.bodyMedium.copyWith(
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: 1,
                            color: AppTheme.borderGrey,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTheme.spacingLarge),
                    // Sign Up Link
                    Center(
                      child: RichText(
                        text: TextSpan(
                          text: 'Pas de compte? ',
                          style: AppTheme.bodyLarge.copyWith(
                            color: AppTheme.textSecondary,
                          ),
                          children: [
                            WidgetSpan(
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.of(context)
                                      .pushNamed(RouterGenerator.registerRoute);
                                },
                                child: Text(
                                  'Créer un compte',
                                  style: AppTheme.bodyLarge.copyWith(
                                    color: AppTheme.primaryOrange,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppTheme.spacingXLarge),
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
