import 'package:easy_learn/features/Authentication/data/user_model.dart';
import 'package:easy_learn/features/Chats/presentation/cubit/chat_cubit.dart';
import 'package:easy_learn/features/Profile/presentation/cubit/profile_cubit.dart';
import 'package:easy_learn/features/Profile/presentation/views/update_user_profile.dart';

import '../../features/Chats/presentation/views/user_chat_screen.dart';
import '../../features/Chats/presentation/views/users_view.dart';
import '../../features/Home/data/post_model.dart';
import '../../features/Home/presentation/cubit/post_cubit.dart';

import '../../features/Home/presentation/views/add_comment_screen.dart';
import '../../features/Home/presentation/views/add_post_screen.dart';
import 'routes.dart';
import '../../features/Authentication/presentation/cubit/auth_cubit.dart';
import '../../features/Home/presentation/views/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/Authentication/presentation/views/signin_view.dart';
import '../../features/Authentication/presentation/views/signup_view.dart';
import '../../features/splash/views/onboarding_view.dart';
import '../../features/splash/views/splash_view.dart';

class AppRouter {
  Route onGenerateRoute(RouteSettings settings) {
    AuthCubit authCubit = AuthCubit();
    PostCubit postCubit = PostCubit();
    ChatCubit chatCubit = ChatCubit();
    switch (settings.name) {
      case Routes.home:
        return MaterialPageRoute(builder: (_) => const Home());
      case Routes.login:
        return MaterialPageRoute(
            builder: (_) => BlocProvider(
                  create: (context) => authCubit,
                  child: const SigninView(),
                ));
      case Routes.signup:
        return MaterialPageRoute(
            builder: (_) => BlocProvider(
                  create: (context) => authCubit,
                  child: const SignupView(),
                ));
      case Routes.splash:
        return MaterialPageRoute(builder: (_) => const SplashView());
      case Routes.onBoarding:
        return MaterialPageRoute(builder: (_) => const OnboardingView());
      case Routes.addPost:
        return MaterialPageRoute(
            builder: (_) => BlocProvider(
                  create: (context) => postCubit,
                  child: const AddPostScreen(),
                ));
      case Routes.addComment:
        PostModel postModel = settings.arguments as PostModel;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => postCubit,
            child: AddCommentScreen(postModel: postModel),
          ),
        );
      case Routes.usersView:
        return MaterialPageRoute(
            builder: (_) => BlocProvider(
                  create: (context) => chatCubit,
                  child: const UsersView(),
                ));
      case Routes.userChat:
        UserModel userModel = settings.arguments as UserModel;
        return MaterialPageRoute(
            builder: (_) => BlocProvider(
                  create: (context) => chatCubit,
                  child: UserChatScreen(user: userModel),
                ));
      case Routes.editProfile:
        return MaterialPageRoute(
            builder: (_) => BlocProvider(
                  create: (context) => ProfileCubit(),
                  child: const UpdateUserProfile(),
                ));
      default:
        return MaterialPageRoute(
            builder: (_) => Scaffold(
                body: Center(
                    child: Text('No route defined for ${settings.name}'))));
    }
  }
}
