import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:page_transition/page_transition.dart';

import '../../../core/themes/theme_class.dart';
import '../../../core/utils/utils.dart';
import '../../Home/presentation/views/home.dart';
import 'onboarding_view.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key, required this.theme});
  final ThemeClass theme;
  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      backgroundColor: theme.kBGColor,
      splash: kLogoIcon,
      splashIconSize: ScreenUtil.defaultSize.width / 2,
      nextScreen: FirebaseAuth.instance.currentUser == null ||
              FirebaseAuth.instance.currentUser?.emailVerified == false
          ? OnboardingView(
              theme: theme,
            )
          : Home(
              theme: theme,
            ),
      splashTransition: SplashTransition.fadeTransition,
      duration: 3000,
      pageTransitionType: PageTransitionType.bottomToTop,
    );
  }
}
