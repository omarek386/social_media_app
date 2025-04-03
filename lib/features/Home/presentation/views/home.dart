import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/media_query.dart';
import '../../../../generated/l10n.dart';
import '../../../Chats/presentation/cubit/chat_cubit.dart';
import '../../../Chats/presentation/views/chate_screen.dart';
import '../../../Profile/presentation/cubit/profile_cubit.dart';
import '../../../Profile/presentation/views/profile_screen.dart';
import '../cubit/post_cubit.dart';
import 'home_screen.dart';

class Home extends StatefulWidget {
  const Home({super.key, required this.theme});
  final ThemeClass theme;

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  NotchBottomBarController notchBottomBarController =
      NotchBottomBarController();

  late List pages;
  @override
  void initState() {
    super.initState();
    pages = [
      BlocProvider(
        create: (context) => PostCubit(),
        child: HomeScreen(
          theme: widget.theme,
        ),
      ),
      BlocProvider(
        create: (context) => ChatCubit(),
        child: ChatScreen(
          theme: widget.theme,
        ),
      ),
      BlocProvider(
        create: (context) => ProfileCubit(),
        child: ProfileScreen(
          theme: widget.theme,
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    var animatedNotchBottomBar = AnimatedNotchBottomBar(
      color: widget.theme.kPrimaryColor,
      notchBottomBarController: notchBottomBarController,
      bottomBarItems: [
        BottomBarItem(
            inActiveItem: const Icon(
              Icons.home_filled,
              color: Colors.blueGrey,
            ),
            activeItem: const Icon(
              Icons.home_filled,
              color: Colors.blueAccent,
            ),
            itemLabel: S.of(context).home),
        BottomBarItem(
            inActiveItem: const Icon(
              Icons.chat_bubble,
              color: Colors.blueGrey,
            ),
            activeItem: const Icon(
              Icons.chat_bubble,
              color: Colors.blueAccent,
            ),
            itemLabel: S.of(context).chats),
        BottomBarItem(
            inActiveItem: const Icon(
              Icons.person,
              color: Colors.blueGrey,
            ),
            activeItem: const Icon(
              Icons.person,
              color: Colors.blueAccent,
            ),
            itemLabel: S.of(context).profile),
      ],
      onTap: (index) {
        setState(() {
          notchBottomBarController.jumpTo(index);
        });
      },
      kIconSize: context.screenWidth / 20,
      kBottomRadius: context.screenWidth / 20,
    );
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: widget.theme.kBGColor,
        bottomNavigationBar: animatedNotchBottomBar,
        body: pages[notchBottomBarController.index],
      ),
    );
  }
}
