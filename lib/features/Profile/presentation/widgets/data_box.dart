import '../../../../core/utils/utils.dart';
import 'package:flutter/material.dart';

class DataBox extends StatelessWidget {
  const DataBox({
    super.key,
    required this.text,
  });
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
        alignment: Alignment.center,
        width: ScreenSize.width,
        height: ScreenSize.height / 12,
        decoration: BoxDecoration(
          color: kThirdColor,
          borderRadius: BorderRadius.circular(ScreenSize.width / 20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: Colors.white,
            fontFamily: kBodyfont,
            fontSize: ScreenSize.width / 20,
          ),
        ));
  }
}
