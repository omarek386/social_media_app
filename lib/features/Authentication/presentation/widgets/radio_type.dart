import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/utils.dart';

class RadioTypeWidget extends StatelessWidget {
  const RadioTypeWidget(
      {super.key,
      required this.userType,
      required this.onChange,
      required this.title});
  final String? userType;
  final ValueChanged<String?> onChange;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<String>(
          activeColor: kPrimaryColor,
          value: title,
          groupValue: userType,
          onChanged: onChange,
        ),
        Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: ScreenUtil.defaultSize.width / 30,
            fontFamily: kBodyfont,
          ),
        ),
      ],
    );
  }
}
