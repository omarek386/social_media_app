import 'package:flutter/material.dart';

import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/media_query.dart';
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
        width: context.screenWidth,
        height: context.screenHeight / 12,
        decoration: BoxDecoration(
          color: theme.kThirdColor,
          borderRadius: BorderRadius.circular(context.screenWidth / 20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: const Color(0xffBBE1FA),
            fontFamily: kBodyfont,
            fontSize: context.screenWidth / 20,
          ),
        ));
  }
}
