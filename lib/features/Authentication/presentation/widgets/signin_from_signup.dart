import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/utils/utils.dart';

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
            fontSize: 15.sp,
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
              fontSize: 15.sp,
              fontFamily: kBodyfont,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
