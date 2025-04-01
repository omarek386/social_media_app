import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/utils.dart';

class ReciveMessageWidget extends StatelessWidget {
  const ReciveMessageWidget(
      {super.key,
      required this.message,
      required this.time,
      required this.theme});
  final String message;
  final String time;
  final ThemeClass theme;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: 0.7.sw,
          minWidth: 0.3.sw,
        ),
        margin: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
        decoration: BoxDecoration(
          color: theme.kSecondaryColor,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20.r),
            topRight: Radius.circular(20.r),
            bottomRight: Radius.circular(20.r),
          ),
        ),
        child: Column(
          spacing: 5.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message,
              style: TextStyle(
                color: Colors.white,
                fontSize: 15.sp,
                fontFamily: kBodyfont,
              ),
            ),
            Text(
              time,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 10.sp,
                fontFamily: kBodyfont,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
