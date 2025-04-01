import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/repo/app_repo.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/utils.dart';

class HomeScreenDrawer extends StatelessWidget {
  const HomeScreenDrawer({
    super.key,
    required this.theme,
  });
  final ThemeClass theme;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: theme.kPrimaryColor,
      child: ListView(
        children: [
          DrawerHeader(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  kLogoIcon,
                  height: ScreenUtil.defaultSize.height / 10,
                ),
                Text(
                  'User Name',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: ScreenUtil.defaultSize.width / 20,
                    fontFamily: kHeaderfont,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(
              Icons.edit,
              color: Colors.black,
            ),
            title: Text(
              'Edit Profile',
              style: TextStyle(
                color: Colors.black,
                fontSize: ScreenUtil.defaultSize.width / 20,
              ),
            ),
            onTap: () {
              Navigator.of(context).pushNamed(Routes.editProfile);
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.style,
              color: Colors.black,
            ),
            title: Text(
              'change Theme',
              style: TextStyle(
                color: Colors.black,
                fontSize: ScreenUtil.defaultSize.width / 20,
              ),
            ),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(
              Icons.logout,
              color: Colors.black,
            ),
            title: Text(
              'Logout',
              style: TextStyle(
                color: Colors.black,
                fontSize: ScreenUtil.defaultSize.width / 20,
              ),
            ),
            onTap: () async {
              await AppRepo().signOut();
              if (context.mounted) {
                Navigator.of(context).pushReplacementNamed(Routes.login);
              }
            },
          ),
        ],
      ),
    );
  }
}
