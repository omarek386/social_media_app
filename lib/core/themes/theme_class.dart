import 'dart:ui';

enum ThemeClass {
  light(
    kPrimaryColor: Color.fromARGB(255, 94, 184, 244),
    kSecondaryColor: Color.fromARGB(255, 39, 108, 146),
    kThirdColor: Color.fromARGB(255, 19, 87, 133),
    kBGColor: Color.fromARGB(255, 225, 240, 250),
    inputTextColor: Color.fromARGB(255, 7, 40, 61),
    hintText: Color.fromARGB(255, 97, 97, 97),
  ),
  dark(
    kPrimaryColor: Color(0xffBBE1FA),
    kSecondaryColor: Color(0xff3282B8),
    kThirdColor: Color(0xff0F4C75),
    inputTextColor: Color(0xffBBE1FA),
    kBGColor: Color(0xff1B262C),
    hintText: Color.fromARGB(255, 194, 194, 194),
  );

  final Color kPrimaryColor;
  final Color kSecondaryColor;
  final Color kThirdColor;
  final Color inputTextColor;
  final Color kBGColor;
  final Color hintText;

  const ThemeClass({
    required this.kPrimaryColor,
    required this.kSecondaryColor,
    required this.kThirdColor,
    required this.inputTextColor,
    required this.kBGColor,
    required this.hintText,
  });
}
