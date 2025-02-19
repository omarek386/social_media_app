import 'package:easy_learn/core/utils/custom_button.dart';
import 'package:easy_learn/core/utils/utils.dart';
import 'package:easy_learn/features/Authentication/views/signup_view.dart';
import 'package:easy_learn/features/Authentication/widgets/normal_textfield.dart';
import 'package:flutter/material.dart';

class SigninView extends StatefulWidget {
  const SigninView({super.key});
  static String routeName = 'signin';
  @override
  State<SigninView> createState() => _SigninViewState();
}

class _SigninViewState extends State<SigninView> {
  TextEditingController emailIN = TextEditingController();
  TextEditingController passwordIN = TextEditingController();
  GlobalKey<FormState> emailKey = GlobalKey<FormState>();
  GlobalKey<FormState> passwordKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                  formKey: emailKey,
                  controller: emailIN,
                  label: "Email",
                  type: TextInputType.emailAddress,
                  hint: "Enter your email",
                ),
                SizedBox(
                  height: ScreenSize.height / 20,
                ),
                NormalTextfield(
                  formKey: passwordKey,
                  controller: passwordIN,
                  label: "Password",
                  type: TextInputType.visiblePassword,
                  hint: "Enter your password",
                ),
                SizedBox(
                  height: ScreenSize.height / 20,
                ),
                CustomButton(
                  text: "Sign In",
                  onTap: () {},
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
                          SignupView.routeName,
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
        ));
  }
}
