// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:easy_learn/core/constants/cach_keys.dart';
import 'package:easy_learn/core/services/database/cache_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/Authentication/data/user_model.dart';
import '../../features/Authentication/presentation/cubit/auth_cubit.dart';
import '../../features/Authentication/presentation/views/signin_view.dart';
import '../../features/Authentication/presentation/views/signup_view.dart';
import '../../features/Chats/presentation/cubit/chat_cubit.dart';
import '../../features/Chats/presentation/views/user_chat_screen.dart';
import '../../features/Chats/presentation/views/users_view.dart';
import '../../features/Home/data/post_model.dart';
import '../../features/Home/presentation/cubit/post_cubit.dart';
import '../../features/Home/presentation/views/add_comment_screen.dart';
import '../../features/Home/presentation/views/add_post_screen.dart';
import '../../features/Home/presentation/views/home.dart';
import '../../features/Profile/presentation/cubit/profile_cubit.dart';
import '../../features/Profile/presentation/views/update_user_profile.dart';
import '../../features/splash/views/onboarding_view.dart';
import '../../features/splash/views/splash_view.dart';
import '../themes/theme_class.dart';
import 'routes.dart';

class AppRouter {
  Route onGenerateRoute(RouteSettings settings) {
    AuthCubit authCubit = AuthCubit();
    PostCubit postCubit = PostCubit();
    ChatCubit chatCubit = ChatCubit();
    bool? isDarkMode = CacheHelper.getData(key: isDarkModeKey);

    // if (CacheHelper.getData(key: isDarkModeKey) == null) {
    //   ThemeClass theme = ThemeClass.light;
    // }
    ThemeClass theme = isDarkMode ?? true ? ThemeClass.dark : ThemeClass.light;
    switch (settings.name) {
      case Routes.home:
        return MaterialPageRoute(
            builder: (_) => Home(
                  theme: theme,
                ));
      case Routes.login:
        return MaterialPageRoute(
            builder: (_) => BlocProvider(
                  create: (context) => authCubit,
                  child: SigninView(
                    theme: theme,
                  ),
                ));
      case Routes.signup:
        return MaterialPageRoute(
            builder: (_) => BlocProvider(
                  create: (context) => authCubit,
                  child: SignupView(
                    theme: theme,
                  ),
                ));
      case Routes.splash:
        return MaterialPageRoute(
            builder: (_) => SplashView(
                  theme: theme,
                ));
      case Routes.onBoarding:
        return MaterialPageRoute(
            builder: (_) => OnboardingView(
                  theme: theme,
                ));
      case Routes.addPost:
        return MaterialPageRoute(
            builder: (_) => BlocProvider(
                  create: (context) => postCubit,
                  child: AddPostScreen(
                    theme: theme,
                  ),
                ));
      case Routes.addComment:
        PostModel postModel = settings.arguments as PostModel;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => postCubit,
            child: AddCommentScreen(postModel: postModel, theme: theme),
          ),
        );
      case Routes.usersView:
        return MaterialPageRoute(
            builder: (_) => BlocProvider(
                  create: (context) => chatCubit,
                  child: UsersView(
                    theme: theme,
                  ),
                ));
      case Routes.userChat:
        UserModel userModel = settings.arguments as UserModel;
        return MaterialPageRoute(
            builder: (_) => BlocProvider(
                  create: (context) => chatCubit,
                  child: UserChatScreen(
                    user: userModel,
                    theme: theme,
                  ),
                ));
      case Routes.editProfile:
        return MaterialPageRoute(
            builder: (_) => BlocProvider(
                  create: (context) => ProfileCubit(),
                  child: UpdateUserProfile(
                    theme: theme,
                  ),
                ));
      default:
        return MaterialPageRoute(
            builder: (_) => Scaffold(
                body: Center(
                    child: Text('No route defined for ${settings.name}'))));
    }
  }
}
