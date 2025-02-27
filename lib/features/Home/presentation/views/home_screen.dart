import 'package:easy_learn/features/Home/presentation/widgets/add_post_button.dart';
import 'package:easy_learn/features/Home/presentation/widgets/post_view.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/utils.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBGColor,
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
        backgroundColor: kBGColor,
        title: Text(
          'Home screen',
          style: TextStyle(
            color: Colors.white,
            fontSize: ScreenSize.width / 15,
            fontFamily: kHeaderfont,
          ),
        ),
      ),
      drawer: Drawer(
        backgroundColor: kPrimaryColor,
        child: ListView(
          children: [
            DrawerHeader(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    kLogoIcon,
                    height: ScreenSize.height / 10,
                  ),
                  Text(
                    'User Name',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: ScreenSize.width / 20,
                      fontFamily: kHeaderfont,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(
                Icons.edit,
                color: Colors.black,
              ),
              title: Text(
                'Edit Profile',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: ScreenSize.width / 20,
                ),
              ),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(
                Icons.style,
                color: Colors.black,
              ),
              title: Text(
                'change Theme',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: ScreenSize.width / 20,
                ),
              ),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(
                Icons.logout,
                color: Colors.black,
              ),
              title: Text(
                'Logout',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: ScreenSize.width / 20,
                ),
              ),
              onTap: () async {},
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: ScreenSize.width / 30,
          vertical: ScreenSize.height / 80,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AddPostButton(),
            SizedBox(
              height: ScreenSize.height / 20,
            ),
            Divider(),
            PostView(),
          ],
        ),
      ),
    );
  }
}
