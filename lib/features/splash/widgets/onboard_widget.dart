import 'package:easy_learn/core/utils/utils.dart';
import 'package:flutter/material.dart';

class OnboardWidget extends StatelessWidget {
  const OnboardWidget({
    super.key,
    required this.title,
    required this.image,
    required this.subtitle,
  });
  final String title;
  final String image;
  final String subtitle;
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Image.asset(
          image,
          fit: BoxFit.cover,
          width: double.infinity,
          height: ScreenSize.height / 2,
        ),
        Container(
          alignment: Alignment.bottomCenter,
          width: ScreenSize.width,
          height: ScreenSize.height / 2,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                kBGColor,
                Colors.transparent,
              ],
            ),
          ),
        ),
        Positioned(
          top: ScreenSize.height / 15,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: ScreenSize.width,
              ),
              SizedBox(
                height: ScreenSize.height / 2.2,
              ),
              Text(
                title,
                style: TextStyle(
                  fontSize: ScreenSize.width / 18,
                  color: Colors.white,
                  fontFamily: kHeaderfont,
                ),
              ),
              SizedBox(
                height: ScreenSize.height / 15,
              ),
              SizedBox(
                width: ScreenSize.width / 1.2,
                child: Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: ScreenSize.width / 25,
                    color: Colors.white,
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
