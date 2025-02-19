import 'package:easy_learn/features/Authentication/views/signin_view.dart';
import 'package:easy_learn/features/Authentication/views/signup_view.dart';
import 'package:easy_learn/features/splash/views/splash_view.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        SplashView.routeName: (context) => const SplashView(),
        SigninView.routeName: (context) => const SigninView(),
        SignupView.routeName: (context) => const SignupView(),
      },
      initialRoute: SplashView.routeName,
    );
  }
}
