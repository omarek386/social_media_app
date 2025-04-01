import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:stylish_dialog/stylish_dialog.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/custom_button.dart';
import '../../../../core/utils/utils.dart';
import '../cubit/auth_cubit.dart';
import '../widgets/normal_textfield.dart';
import '../widgets/secret_textfield.dart';
import '../widgets/signin_with_google_button.dart';
import '../widgets/signup_from_signin.dart';

class SigninView extends StatefulWidget {
  const SigninView({super.key, required this.theme});

  final ThemeClass theme;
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
            color: widget.theme.kPrimaryColor,
          ),
          child: Scaffold(
            backgroundColor: widget.theme.kBGColor,
            body: Padding(
              padding: EdgeInsets.only(
                left: ScreenUtil.defaultSize.width / 30,
                right: ScreenUtil.defaultSize.width / 30,
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      SizedBox(
                        height: ScreenUtil.defaultSize.height / 15,
                      ),
                      Image.asset(
                        "assets/images/demo.png",
                        width: ScreenUtil.defaultSize.width / 1.3,
                        height: ScreenUtil.defaultSize.height / 4,
                      ),
                      SizedBox(
                        height: ScreenUtil.defaultSize.height / 30,
                      ),
                      //* Sign In Text
                      Row(
                        children: [
                          Text(
                            "Sign In",
                            style: TextStyle(
                              color: widget.theme.kPrimaryColor,
                              fontSize: ScreenUtil.defaultSize.width / 10,
                              fontWeight: FontWeight.bold,
                              fontFamily: kHeaderfont,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: ScreenUtil.defaultSize.height / 20,
                      ),
                      //* Email Textfield
                      NormalTextfield(
                        theme: widget.theme,
                        controller: context.read<AuthCubit>().emailIN,
                        formKey: context.read<AuthCubit>().emailKeyIN,
                        label: "Email",
                        type: TextInputType.emailAddress,
                        hint: "Enter your email",
                        validator: context.read<AuthCubit>().emailValidator,
                      ),
                      SizedBox(
                        height: ScreenUtil.defaultSize.height / 20,
                      ),
                      //* Password Textfield
                      SecretTextField(
                        theme: widget.theme,
                        controller: context.read<AuthCubit>().passwordIN,
                        formKey: context.read<AuthCubit>().passwordKeyIN,
                        label: "Password",
                        type: TextInputType.visiblePassword,
                        hint: "Enter your password",
                        validator: context.read<AuthCubit>().passwordValidator,
                      ),
                      SizedBox(
                        height: ScreenUtil.defaultSize.height / 20,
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
                        theme: widget.theme,
                      ),
                      SizedBox(
                        height: ScreenUtil.defaultSize.height / 20,
                      ),
                      SigninWithGoogleButton(
                        theme: widget.theme,
                      ),
                      SizedBox(
                        height: ScreenUtil.defaultSize.height / 20,
                      ),
                      SignupFromSignin(
                        theme: widget.theme,
                      ),
                      SizedBox(
                        height: ScreenUtil.defaultSize.height / 20,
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
