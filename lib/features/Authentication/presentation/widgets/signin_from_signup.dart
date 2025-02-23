import '../../../../core/router/routes.dart';
import '../../../../core/utils/utils.dart';
import 'package:flutter/material.dart';

class SigninFromSignup extends StatelessWidget {
  const SigninFromSignup({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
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
            Navigator.pushNamed(context, Routes.login);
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
    );
  }
}
