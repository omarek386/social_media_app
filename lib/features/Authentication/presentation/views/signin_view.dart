import '../../../../core/utils/custom_button.dart';
import '../../../../core/utils/utils.dart';
import '../cubit/auth_cubit.dart';
import '../widgets/normal_textfield.dart';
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
                        formKey: context.read<AuthCubit>().emailKeyIN,
                        controller: context.read<AuthCubit>().emailIN,
                        label: "Email",
                        type: TextInputType.emailAddress,
                        hint: "Enter your email",
                      ),
                      SizedBox(
                        height: ScreenSize.height / 20,
                      ),
                      //* Password Textfield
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
                      //* Sign In Button
                      CustomButton(
                        text: "Sign In",
                        onTap: () {
                          context.read<AuthCubit>().signIn();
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
              )),
        );
      },
    );
  }
}
