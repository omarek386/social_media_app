import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/utils.dart';

class SignupFromSignin extends StatelessWidget {
  const SignupFromSignin({
    super.key,
    required this.theme,
  });
  final ThemeClass theme;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have an account?",
          style: TextStyle(
            color: Colors.white,
            fontSize: 15.sp,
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
              color: theme.kPrimaryColor,
              fontSize: 15.sp,
              fontWeight: FontWeight.bold,
              fontFamily: kBodyfont,
            ),
          ),
        ),
      ],
    );
  }
}
