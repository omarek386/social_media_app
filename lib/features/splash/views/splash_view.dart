import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:page_transition/page_transition.dart';

import '../../../core/utils/utils.dart';
import '../../Home/presentation/views/home.dart';
import 'onboarding_view.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});
  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      backgroundColor: kBGColor,
      splash: kLogoIcon,
      splashIconSize: ScreenUtil.defaultSize.width / 2,
      nextScreen: FirebaseAuth.instance.currentUser == null ||
              FirebaseAuth.instance.currentUser?.emailVerified == false
          ? const OnboardingView()
          : const Home(),
      splashTransition: SplashTransition.fadeTransition,
      duration: 3000,
      pageTransitionType: PageTransitionType.bottomToTop,
    );
  }
}
