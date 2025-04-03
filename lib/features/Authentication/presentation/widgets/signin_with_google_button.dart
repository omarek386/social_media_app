import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/media_query.dart';
import '../../../../core/utils/utils.dart';
import '../../../../generated/l10n.dart';
import '../cubit/auth_cubit.dart';

class SigninWithGoogleButton extends StatelessWidget {
  const SigninWithGoogleButton({
    super.key,
    required this.theme,
  });
  final ThemeClass theme;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
      minWidth: context.screenWidth / 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.r),
      ),
      color: theme.kSecondaryColor,
      onPressed: () async {
        await context.read<AuthCubit>().signInWithGoogle();
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "${S.of(context).signInWith} ",
            style: TextStyle(
              color: theme.kBGColor,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              fontFamily: kBodyfont,
            ),
          ),
          Image.asset(
            "assets/images/google.png",
            width: 30.w,
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }
}
