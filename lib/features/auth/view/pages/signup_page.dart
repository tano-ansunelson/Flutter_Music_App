//import 'dart:math';

import 'package:client/core/theme/app_pallate.dart';
import 'package:client/core/widgets/loader.dart';
import 'package:client/core/widgets/utils.dart';
//import 'package:client/features/auth/repositories/auth_remote_repository.dart';
import 'package:client/features/auth/view/pages/login_page.dart';
import 'package:client/features/auth/view/widgets/auth_gradient_button.dart';
import 'package:client/features/auth/view/widgets/custom_field.dart';
import 'package:client/features/auth/viewmodel/auth_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
//import 'package:fpdart/fpdart.dart' hide State;

class SignupPage extends ConsumerStatefulWidget {
  const SignupPage({super.key});

  @override
  ConsumerState<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends ConsumerState<SignupPage> {
  final nameContoller = TextEditingController();
  final emailContoller = TextEditingController();
  final passwordContoller = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    nameContoller.dispose();
    emailContoller.dispose();
    passwordContoller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isloading =
        ref.watch(authViewModelProvider.select((val) => val?.isLoading)) ==
        true;

    ref.listen(authViewModelProvider, (_, next) {
      next?.when(
        data: (data) {
          showSnackBar(
            context,
            'Account created successfully! Please login to continue.',
          );
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LoginPage()),
          );
        },
        error: (error, st) {
          showSnackBar(context, error.toString());
        },
        loading: () {},
      );
    });

    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false),
      body: isloading
          ? const Loader()
          : Padding(
              padding: const EdgeInsets.all(15.0),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Signup Page",
                      style: TextStyle(
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    //Name
                    CustomField(hintText: "Name", controller: nameContoller),
                    const SizedBox(height: 15),
                    //Email
                    CustomField(hintText: "Email", controller: emailContoller),
                    const SizedBox(height: 15),
                    //Password
                    CustomField(
                      obscureText: true,
                      hintText: "Password",
                      controller: passwordContoller,
                    ),
                    const SizedBox(height: 15),
                    //Signup Button
                    AuthGradientButton(
                      buttonText: "Signup",
                      onPressed: () async {
                        if (formKey.currentState!.validate()) {
                          await ref
                              .read(authViewModelProvider.notifier)
                              .signupUser(
                                name: nameContoller.text.trim(),
                                email: emailContoller.text.trim(),
                                password: passwordContoller.text.trim(),
                              );
                        } else {
                          showSnackBar(context, "Please fill all the fields");
                        }
                      },
                    ),
                    const SizedBox(height: 18),
                    //Login Text
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginPage(),
                          ),
                        );
                      },
                      child: RichText(
                        text: TextSpan(
                          text: "Already have an account? ",
                          style: Theme.of(context).textTheme.titleMedium,
                          children: [
                            TextSpan(
                              text: "Login",
                              style: TextStyle(
                                color: AppPallate.gradient2,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
