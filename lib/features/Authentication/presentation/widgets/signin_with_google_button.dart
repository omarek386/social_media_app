import '../../../../core/utils/utils.dart';
import 'package:flutter/material.dart';

class SigninWithGoogleButton extends StatelessWidget {
  const SigninWithGoogleButton({
    super.key,
  });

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
      color: kSecondaryColor,
      onPressed: () {},
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Sign In with ",
            style: TextStyle(
              color: kBGColor,
              fontSize: ScreenSize.width / 20,
              fontWeight: FontWeight.bold,
              fontFamily: kBodyfont,
            ),
          ),
          Image.asset(
            "assets/images/google.png",
            width: ScreenSize.width / 10,
            height: ScreenSize.height / 20,
          ),
        ],
      ),
    );
  }
}
