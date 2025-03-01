import 'dart:developer';

import '../../../../core/utils/custom_button.dart';
import '../../../../core/utils/utils.dart';
import '../cubit/auth_cubit.dart';
import '../widgets/normal_textfield.dart';
import '../widgets/secret_textfield.dart';
import '../widgets/signin_with_google_button.dart';
import '../widgets/signup_from_signin.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:stylish_dialog/stylish_dialog.dart';

import '../../../../core/router/routes.dart';

class SigninView extends StatefulWidget {
  const SigninView({super.key});
  @override
  State<SigninView> createState() => _SigninViewState();
}

class _SigninViewState extends State<SigninView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    context.read<AuthCubit>().getLocation();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSignInSuccess) {
          if (FirebaseAuth.instance.currentUser!.emailVerified) {
            Navigator.pushReplacementNamed(context, Routes.home);
            StylishDialog(
              context: context,
              alertType: StylishDialogType.SUCCESS,
              title: const Text('Success'),
              content: const Text('You have successfully signed in'),
            ).show();
          } else {
            StylishDialog(
              context: context,
              alertType: StylishDialogType.INFO,
              title: const Text('oops!'),
              content: const Text('Please verify your email'),
            ).show();
          }
        } else if (state is AuthSignInFailed) {
          StylishDialog(
            context: context,
            alertType: StylishDialogType.ERROR,
            title: const Text('Error'),
            content: Text(state.message),
          ).show();
        } else if (state is AuthLocationFailed) {
          StylishDialog(
            context: context,
            alertType: StylishDialogType.ERROR,
            title: const Text('Error'),
            content: Text(state.message),
          ).show();
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: state is AuthSignInLoading,
          progressIndicator: CircularProgressIndicator(
            color: kPrimaryColor,
          ),
          child: Scaffold(
            backgroundColor: kBGColor,
            body: Padding(
              padding: EdgeInsets.only(
                left: ScreenSize.width / 30,
                right: ScreenSize.width / 30,
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      SizedBox(
                        height: ScreenSize.height / 15,
                      ),
                      Image.asset(
                        "assets/images/demo.png",
                        width: ScreenSize.width / 1.3,
                        height: ScreenSize.height / 4,
                      ),
                      SizedBox(
                        height: ScreenSize.height / 30,
                      ),
                      //* Sign In Text
                      Row(
                        children: [
                          Text(
                            "Sign In",
                            style: TextStyle(
                              color: kPrimaryColor,
                              fontSize: ScreenSize.width / 10,
                              fontWeight: FontWeight.bold,
                              fontFamily: kHeaderfont,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: ScreenSize.height / 20,
                      ),
                      //* Email Textfield
                      NormalTextfield(
                        controller: context.read<AuthCubit>().emailIN,
                        formKey: context.read<AuthCubit>().emailKeyIN,
                        label: "Email",
                        type: TextInputType.emailAddress,
                        hint: "Enter your email",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          if (!value.contains('@')) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: ScreenSize.height / 20,
                      ),
                      //* Password Textfield
                      SecretTextField(
                        controller: context.read<AuthCubit>().passwordIN,
                        formKey: context.read<AuthCubit>().passwordKeyIN,
                        label: "Password",
                        type: TextInputType.visiblePassword,
                        hint: "Enter your password",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          if (value.length < 8) {
                            return 'Password must be at least 8 characters';
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: ScreenSize.height / 20,
                      ),
                      //* Sign In Button
                      CustomButton(
                        text: "Sign In",
                        onTap: () {
                          log("Sign In button pressed"); // Debugging print
                          if (_formKey.currentState!.validate()) {
                            log("Form is valid"); // Debugging print
                            context.read<AuthCubit>().signIn();
                          } else {
                            log("Form is invalid"); // Debugging print
                          }
                        },
                      ),
                      SizedBox(
                        height: ScreenSize.height / 20,
                      ),
                      SigninWithGoogleButton(),
                      SizedBox(
                        height: ScreenSize.height / 20,
                      ),
                      SignupFromSignin(),
                      SizedBox(
                        height: ScreenSize.height / 20,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
