import 'package:easy_learn/core/utils/utils.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBGColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        backgroundColor: kBGColor,
        title: Text(
          'profile',
          style: TextStyle(
            color: Colors.white,
            fontSize: ScreenSize.width / 20,
          ),
        ),
      ),
    );
  }
}
