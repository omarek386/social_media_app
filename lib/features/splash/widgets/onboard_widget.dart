import 'package:flutter/material.dart';

import '../../../core/themes/theme_class.dart';
import '../../../core/utils/media_query.dart';
import '../../../core/utils/utils.dart';

class OnboardWidget extends StatelessWidget {
  const OnboardWidget({
    super.key,
    required this.title,
    required this.image,
    required this.subtitle,
    required this.theme,
  });
  final String title;
  final String image;
  final String subtitle;
  final ThemeClass theme;
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Image.asset(
          image,
          fit: BoxFit.cover,
          width: double.infinity,
          height: context.screenHeight / 2,
        ),
        Container(
          alignment: Alignment.bottomCenter,
          width: context.screenWidth,
          height: context.screenHeight / 2,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                theme.kBGColor,
                Colors.transparent,
              ],
            ),
          ),
        ),
        Positioned(
          top: context.screenHeight / 15,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: context.screenWidth,
              ),
              SizedBox(
                height: context.screenHeight / 2.2,
              ),
              Text(
                title,
                style: TextStyle(
                  fontSize: context.screenWidth / 18,
                  fontFamily: kHeaderfont,
                ),
              ),
              SizedBox(
                height: context.screenHeight / 15,
              ),
              SizedBox(
                width: context.screenWidth / 1.2,
                child: Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: context.screenWidth / 25,
                    fontFamily: kBodyfont,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
