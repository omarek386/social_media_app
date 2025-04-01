import '../../../../core/themes/theme_class.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/utils.dart';

class DataBox extends StatelessWidget {
  const DataBox({
    super.key,
    required this.text,
    required this.theme,
  });
  final String text;
  final ThemeClass theme;

  @override
  Widget build(BuildContext context) {
    return Container(
        alignment: Alignment.center,
        width: ScreenUtil.defaultSize.width,
        height: ScreenUtil.defaultSize.height / 12,
        decoration: BoxDecoration(
          color: theme.kThirdColor,
          borderRadius:
              BorderRadius.circular(ScreenUtil.defaultSize.width / 20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: Colors.white,
            fontFamily: kBodyfont,
            fontSize: ScreenUtil.defaultSize.width / 20,
          ),
        ));
  }
}
