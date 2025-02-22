import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:easy_learn/core/utils/utils.dart';
import 'package:easy_learn/features/Home/presentation/views/home.dart';
import 'package:easy_learn/features/splash/views/onboarding_view.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});
  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);
    return AnimatedSplashScreen(
      backgroundColor: kBGColor,
      splash: kLogoIcon,
      splashIconSize: ScreenSize.width / 2,
      nextScreen: FirebaseAuth.instance.currentUser == null
          ? const OnboardingView()
          : Home(),
      splashTransition: SplashTransition.fadeTransition,
      duration: 3000,
      pageTransitionType: PageTransitionType.bottomToTop,
    );
  }
}
