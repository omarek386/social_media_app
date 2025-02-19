import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:easy_learn/core/utils/utils.dart';
import 'package:easy_learn/features/splash/views/onboarding_view.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});
  static String routeName = 'SplashView';
  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);
    return AnimatedSplashScreen(
      backgroundColor: kBGColor,
      splash: kLogoIcon,
      splashIconSize: ScreenSize.width / 2,
      nextScreen: const OnboardingView(),
      splashTransition: SplashTransition.fadeTransition,
      duration: 3000,
      pageTransitionType: PageTransitionType.bottomToTop,
    );
  }
}
