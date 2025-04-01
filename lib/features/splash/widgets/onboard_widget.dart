import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/themes/theme_class.dart';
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
          height: ScreenUtil.defaultSize.height / 2,
        ),
        Container(
          alignment: Alignment.bottomCenter,
          width: ScreenUtil.defaultSize.width,
          height: ScreenUtil.defaultSize.height / 2,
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
          top: ScreenUtil.defaultSize.height / 15,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: ScreenUtil.defaultSize.width,
              ),
              SizedBox(
                height: ScreenUtil.defaultSize.height / 2.2,
              ),
              Text(
                title,
                style: TextStyle(
                  fontSize: ScreenUtil.defaultSize.width / 18,
                  color: Colors.white,
                  fontFamily: kHeaderfont,
                ),
              ),
              SizedBox(
                height: ScreenUtil.defaultSize.height / 15,
              ),
              SizedBox(
                width: ScreenUtil.defaultSize.width / 1.2,
                child: Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: ScreenUtil.defaultSize.width / 25,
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
