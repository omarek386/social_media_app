import 'package:easy_learn/core/utils/utils.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.text, required this.onTap});
  final String text;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      minWidth: ScreenSize.width / 2,
      height: ScreenSize.height / 15,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          ScreenSize.width / 40,
        ),
      ),
      color: kPrimaryColor,
      onPressed: onTap,
      child: Text(
        text,
        style: TextStyle(
          color: kBGColor,
          fontSize: ScreenSize.width / 15,
          fontWeight: FontWeight.bold,
          fontFamily: kBodyfont,
        ),
      ),
    );
  }
}
