import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import '../../../Chats/presentation/cubit/chat_cubit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../cubit/post_cubit.dart';
import '../../../../core/utils/utils.dart';
import '../../../Chats/presentation/views/chate_screen.dart';
import 'home_screen.dart';
import '../../../Profile/presentation/cubit/profile_cubit.dart';
import '../../../Profile/presentation/views/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  NotchBottomBarController notchBottomBarController =
      NotchBottomBarController();

  List pages = [
    BlocProvider(
      create: (context) => PostCubit(),
      child: const HomeScreen(),
    ),
    BlocProvider(
      create: (context) => ChatCubit(),
      child: const ChatScreen(),
    ),
    BlocProvider(
      create: (context) => ProfileCubit(),
      child: const ProfileScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    var animatedNotchBottomBar = AnimatedNotchBottomBar(
      color: kPrimaryColor,
      notchBottomBarController: notchBottomBarController,
      bottomBarItems: [
        const BottomBarItem(
            inActiveItem: Icon(
              Icons.home_filled,
              color: Colors.blueGrey,
            ),
            activeItem: Icon(
              Icons.home_filled,
              color: Colors.blueAccent,
            ),
            itemLabel: 'Home'),
        const BottomBarItem(
            inActiveItem: Icon(
              Icons.chat_bubble,
              color: Colors.blueGrey,
            ),
            activeItem: Icon(
              Icons.chat_bubble,
              color: Colors.blueAccent,
            ),
            itemLabel: 'chats'),
        const BottomBarItem(
            inActiveItem: Icon(
              Icons.person,
              color: Colors.blueGrey,
            ),
            activeItem: Icon(
              Icons.person,
              color: Colors.blueAccent,
            ),
            itemLabel: 'profile'),
      ],
      onTap: (index) {
        setState(() {
          notchBottomBarController.jumpTo(index);
        });
      },
      kIconSize: ScreenUtil.defaultSize.width / 20,
      kBottomRadius: ScreenUtil.defaultSize.width / 20,
    );
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: kBGColor,
        bottomNavigationBar: animatedNotchBottomBar,
        body: pages[notchBottomBarController.index],
      ),
    );
  }
}
