import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/utils.dart';
import '../../../../generated/l10n.dart';

class SigninFromSignup extends StatelessWidget {
  const SigninFromSignup({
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
          S.of(context).alreadyHaveAccount,
          style: TextStyle(
            fontSize: 15.sp,
            fontFamily: kBodyfont,
          ),
        ),
        InkWell(
          onTap: () {
            Navigator.pushNamed(context, Routes.login);
          },
          child: Text(
            S.of(context).signIn, // Replace with your desired text
            style: TextStyle(
              color: theme.kPrimaryColor,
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
