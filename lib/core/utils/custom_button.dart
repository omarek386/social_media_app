import 'media_query.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../themes/theme_class.dart';
import 'utils.dart';

class CustomButton extends StatelessWidget {
  const CustomButton(
      {super.key,
      required this.text,
      required this.onTap,
      required this.theme});
  final String text;
  final VoidCallback onTap;
  final ThemeClass theme;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
      minWidth: context.screenWidth / 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.r),
      ),
      color: theme.kPrimaryColor,
      onPressed: onTap,
      child: Text(
        text,
        style: TextStyle(
          color: theme.kBGColor,
          fontSize:
              20.sp, // updated font size to be consistent with previous changes
          fontWeight: FontWeight.bold,
          fontFamily: kBodyfont,
        ),
      ),
    );
  }
}
