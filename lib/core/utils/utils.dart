import 'package:flutter/material.dart';

const Color kPrimaryColor = Color(0xffBBE1FA);
const Color kSecondaryColor = Color(0xff3282B8);
const Color kThirdColor = Color(0xff0F4C75);
const Color kBGColor = Color(0xff1B262C);
const String kHeaderfont = "PermanentMarker";
const String kBodyfont = "JosefinSans";
const String kSubfont = "Satisfy";
const String kLogoIcon = "assets/images/logo.png";

class ScreenSize {
  static late double width;
  static late double height;

  static void init(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
  }
}
