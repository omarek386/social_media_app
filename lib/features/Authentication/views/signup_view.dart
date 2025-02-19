import 'package:easy_learn/core/utils/custom_button.dart';
import 'package:easy_learn/core/utils/utils.dart';
import 'package:easy_learn/features/Authentication/views/signin_view.dart';
import 'package:easy_learn/features/Authentication/widgets/normal_textfield.dart';
import 'package:easy_learn/features/Authentication/widgets/radio_type.dart';
import 'package:easy_learn/features/Authentication/widgets/secret_textfield.dart';
import 'package:flutter/material.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});
  static String routeName = 'signup';
  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  TextEditingController emailUP = TextEditingController();
  TextEditingController passwordUP = TextEditingController();
  TextEditingController nameUP = TextEditingController();
  TextEditingController phoneUP = TextEditingController();
  String? userType;
  GlobalKey<FormState> emailKey = GlobalKey<FormState>();
  GlobalKey<FormState> passwordKey = GlobalKey<FormState>();
  GlobalKey<FormState> phoneKey = GlobalKey<FormState>();
  GlobalKey<FormState> nameKey = GlobalKey<FormState>();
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
              Stack(
                children: [
                  CircleAvatar(
                    radius: ScreenSize.width / 5,
                    backgroundImage: AssetImage(
                      "assets/images/avatar.png",
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: IconButton(
                      style: IconButton.styleFrom(
                          shape: CircleBorder(), backgroundColor: kBGColor),
                      icon: Icon(
                        Icons.camera_alt,
                        color: kPrimaryColor,
                        size: ScreenSize.width / 15,
                      ),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenSize.height / 30,
              ),
              Row(
                children: [
                  Text(
                    "Sign UP",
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
                controller: nameUP,
                type: TextInputType.name,
                label: "Name",
                formKey: nameKey,
                hint: "Enter your name",
              ),
              SizedBox(
                height: ScreenSize.height / 20,
              ),
              NormalTextfield(
                controller: phoneUP,
                type: TextInputType.phone,
                label: "Phone Number",
                formKey: phoneKey,
                hint: "Enter your phone number",
              ),
              SizedBox(
                height: ScreenSize.height / 20,
              ),
              NormalTextfield(
                controller: emailUP,
                type: TextInputType.emailAddress,
                label: "Email",
                formKey: emailKey,
                hint: "Enter your email",
              ),
              SizedBox(
                height: ScreenSize.height / 20,
              ),
              SecretTextField(
                controller: passwordUP,
                formKey: passwordKey,
                hint: "Enter your password",
                label: "Password",
                type: TextInputType.visiblePassword,
              ),
              SizedBox(
                height: ScreenSize.height / 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  RadioTypeWidget(
                    title: "Student",
                    userType: userType,
                    onChange: (value) {
                      setState(() {
                        userType = value;
                      });
                    },
                  ),
                  RadioTypeWidget(
                    title: "Instructor",
                    userType: userType,
                    onChange: (value) {
                      setState(() {
                        userType = value;
                      });
                    },
                  ),
                  RadioTypeWidget(
                    title: "Graduated",
                    userType: userType,
                    onChange: (value) {
                      setState(() {
                        userType = value;
                      });
                    },
                  ),
                ],
              ),
              SizedBox(
                height: ScreenSize.height / 20,
              ),
              CustomButton(
                text: "Sign Up",
                onTap: () {},
              ),
              SizedBox(
                height: ScreenSize.height / 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: ScreenSize.width / 20,
                      fontFamily: kBodyfont,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, SigninView.routeName);
                    },
                    child: Text(
                      "Sign In", // Replace with your desired text
                      style: TextStyle(
                        color: kPrimaryColor,
                        fontSize: ScreenSize.width / 20,
                        fontFamily: kBodyfont,
                        fontWeight: FontWeight.bold,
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
      ),
    );
  }
}
