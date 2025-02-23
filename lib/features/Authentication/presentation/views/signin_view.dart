import 'package:easy_learn/core/utils/custom_button.dart';
import 'package:easy_learn/core/utils/utils.dart';
import 'package:easy_learn/features/Authentication/presentation/cubit/auth_cubit.dart';
import 'package:easy_learn/features/Authentication/presentation/widgets/normal_textfield.dart';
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
              title: Text('Success'),
              content: Text('You have successfully signed in'),
            ).show();
          } else {
            StylishDialog(
              context: context,
              alertType: StylishDialogType.INFO,
              title: Text('oops!'),
              content: Text('Please verify your email'),
            ).show();
          }
        } else if (state is AuthSignInFailed) {
          StylishDialog(
            context: context,
            alertType: StylishDialogType.ERROR,
            title: Text('Error'),
            content: Text(state.message),
          ).show();
        } else if (state is AuthLocationFailed) {
          StylishDialog(
            context: context,
            alertType: StylishDialogType.ERROR,
            title: Text('Error'),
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
                      NormalTextfield(
                        formKey: context.read<AuthCubit>().emailKeyIN,
                        controller: context.read<AuthCubit>().emailIN,
                        label: "Email",
                        type: TextInputType.emailAddress,
                        hint: "Enter your email",
                      ),
                      SizedBox(
                        height: ScreenSize.height / 20,
                      ),
                      NormalTextfield(
                        formKey: context.read<AuthCubit>().passwordKeyIN,
                        controller: context.read<AuthCubit>().passwordIN,
                        label: "Password",
                        type: TextInputType.visiblePassword,
                        hint: "Enter your password",
                      ),
                      SizedBox(
                        height: ScreenSize.height / 20,
                      ),
                      CustomButton(
                        text: "Sign In",
                        onTap: () {
                          context.read<AuthCubit>().signIn();
                        },
                      ),
                      SizedBox(
                        height: ScreenSize.height / 20,
                      ),
                      MaterialButton(
                        minWidth: ScreenSize.width / 2,
                        height: ScreenSize.height / 15,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            ScreenSize.width / 40,
                          ),
                        ),
                        color: kSecondaryColor,
                        onPressed: () {},
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Sign In with ",
                              style: TextStyle(
                                color: kBGColor,
                                fontSize: ScreenSize.width / 20,
                                fontWeight: FontWeight.bold,
                                fontFamily: kBodyfont,
                              ),
                            ),
                            Image.asset(
                              "assets/images/google.png",
                              width: ScreenSize.width / 10,
                              height: ScreenSize.height / 20,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: ScreenSize.height / 20,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account?",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: ScreenSize.width / 20,
                              fontWeight: FontWeight.bold,
                              fontFamily: kBodyfont,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pushReplacementNamed(
                                context,
                                Routes.signup,
                              );
                            },
                            child: Text(
                              "Sign Up",
                              style: TextStyle(
                                color: kPrimaryColor,
                                fontSize: ScreenSize.width / 20,
                                fontWeight: FontWeight.bold,
                                fontFamily: kBodyfont,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: ScreenSize.height / 20,
                      ),
                    ],
                  ),
                ),
              )),
        );
      },
    );
  }
}
