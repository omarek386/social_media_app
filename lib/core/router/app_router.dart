import 'package:easy_learn/core/router/routes.dart';
import 'package:easy_learn/features/Authentication/presentation/cubit/auth_cubit.dart';
import 'package:easy_learn/features/Home/presentation/views/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/Authentication/presentation/views/signin_view.dart';
import '../../features/Authentication/presentation/views/signup_view.dart';
import '../../features/splash/views/onboarding_view.dart';
import '../../features/splash/views/splash_view.dart';

class AppRouter {
  Route onGenerateRoute(RouteSettings settings) {
    AuthCubit authCubit = AuthCubit();
    switch (settings.name) {
      case Routes.home:
        return MaterialPageRoute(builder: (_) => Home());
      case Routes.login:
        return MaterialPageRoute(
            builder: (_) => BlocProvider(
                  create: (context) => authCubit,
                  child: SigninView(),
                ));
      case Routes.signup:
        return MaterialPageRoute(
            builder: (_) => BlocProvider(
                  create: (context) => authCubit,
                  child: SignupView(),
                ));
      case Routes.splash:
        return MaterialPageRoute(builder: (_) => SplashView());
      case Routes.onBoarding:
        return MaterialPageRoute(builder: (_) => OnboardingView());
      default:
        return MaterialPageRoute(
            builder: (_) => Scaffold(
                body: Center(
                    child: Text('No route defined for ${settings.name}'))));
    }
  }
}
