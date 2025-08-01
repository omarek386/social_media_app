import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:stylish_dialog/stylish_dialog.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/custom_button.dart';
import '../../../../core/utils/media_query.dart';
import '../../../../core/utils/utils.dart';
import '../../../../generated/l10n.dart';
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
              title: Text(S.of(context).success),
              content: Text(S.of(context).signInSuccess),
            ).show();
          } else {
            StylishDialog(
              context: context,
              alertType: StylishDialogType.INFO,
              title: Text(S.of(context).oops),
              content: Text(S.of(context).verifyEmail),
            ).show();
          }
        } else if (state is AuthSignInFailed) {
          StylishDialog(
            context: context,
            alertType: StylishDialogType.ERROR,
            title: Text(S.of(context).error),
            content: Text(state.message),
          ).show();
        } else if (state is AuthLocationFailed) {
          StylishDialog(
            context: context,
            alertType: StylishDialogType.ERROR,
            title: Text(S.of(context).error),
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
                left: context.screenWidth / 30,
                right: context.screenWidth / 30,
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      SizedBox(
                        height: context.screenHeight / 15,
                      ),
                      Image.asset(
                        "assets/images/demo.png",
                        width: context.screenWidth / 1.3,
                        height: context.screenHeight / 4,
                      ),
                      SizedBox(
                        height: context.screenHeight / 30,
                      ),
                      //* Sign In Text
                      Row(
                        children: [
                          Text(
                            S.of(context).signIn,
                            style: TextStyle(
                              color: widget.theme.kPrimaryColor,
                              fontSize: context.screenWidth / 10,
                              fontWeight: FontWeight.bold,
                              fontFamily: kHeaderfont,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: context.screenHeight / 20,
                      ),
                      //* Email Textfield
                      NormalTextfield(
                        theme: widget.theme,
                        controller: context.read<AuthCubit>().emailIN,
                        formKey: context.read<AuthCubit>().emailKeyIN,
                        label: S.of(context).email,
                        type: TextInputType.emailAddress,
                        hint: S.of(context).hintEmail,
                        validator: context.read<AuthCubit>().emailValidator,
                      ),
                      SizedBox(
                        height: context.screenHeight / 20,
                      ),
                      //* Password Textfield
                      SecretTextField(
                        theme: widget.theme,
                        controller: context.read<AuthCubit>().passwordIN,
                        formKey: context.read<AuthCubit>().passwordKeyIN,
                        label: S.of(context).password,
                        type: TextInputType.visiblePassword,
                        hint: S.of(context).hintPassword,
                        validator: context.read<AuthCubit>().passwordValidator,
                      ),
                      SizedBox(
                        height: context.screenHeight / 20,
                      ),
                      //* Sign In Button
                      CustomButton(
                        text: S.of(context).signIn,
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
                        height: context.screenHeight / 20,
                      ),
                      SigninWithGoogleButton(
                        theme: widget.theme,
                      ),
                      SizedBox(
                        height: context.screenHeight / 20,
                      ),
                      SignupFromSignin(
                        theme: widget.theme,
                      ),
                      SizedBox(
                        height: context.screenHeight / 20,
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
