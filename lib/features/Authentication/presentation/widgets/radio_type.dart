import '../../../../core/utils/media_query.dart';
import 'package:flutter/material.dart';

import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/utils.dart';

class RadioTypeWidget extends StatelessWidget {
  const RadioTypeWidget(
      {super.key,
      required this.userType,
      required this.onChange,
      required this.theme,
      required this.title});
  final String? userType;
  final ValueChanged<String?> onChange;
  final String title;
  final ThemeClass theme;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<String>(
          activeColor: theme.kPrimaryColor,
          value: title,
          groupValue: userType,
          onChanged: onChange,
        ),
        Text(
          title,
          style: TextStyle(
            fontSize: context.screenWidth / 30,
            fontFamily: kBodyfont,
          ),
        ),
      ],
    );
  }
}
