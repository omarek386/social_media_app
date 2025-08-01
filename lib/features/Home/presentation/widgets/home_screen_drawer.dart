import 'package:flutter/material.dart';
import 'package:stylish_dialog/stylish_dialog.dart';
import 'package:toggle_switch/toggle_switch.dart';

import '../../../../core/constants/cach_keys.dart';
import '../../../../core/repo/app_repo.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/services/database/cache_helper.dart';
import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/media_query.dart';
import '../../../../core/utils/utils.dart';
import '../../../../generated/l10n.dart';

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
                  height: context.screenHeight / 10,
                ),
                Text(
                  S.of(context).userName,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: context.screenWidth / 20,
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
              S.of(context).editProfile,
              style: TextStyle(
                color: Colors.black,
                fontSize: context.screenWidth / 20,
              ),
            ),
            onTap: () {
              Navigator.of(context).pushNamed(Routes.editProfile);
            },
          ),
          ChangeTheme(theme: theme),
          ListTile(
            leading: const Icon(
              Icons.translate_outlined,
              color: Colors.black,
            ),
            title: Text(
              S.of(context).changeLanguage,
              style: TextStyle(
                color: Colors.black,
                fontSize: context.screenWidth / 20,
              ),
            ),
            trailing: ToggleSwitch(
              minWidth: context.screenWidth / 10,
              minHeight: context.screenHeight / 20,
              // initialLabelIndex: theme.isDarkMode ? 1 : 0,
              totalSwitches: 2,
              // labels: const ['Light', 'Dark'],

              inactiveBgColor: theme.hintText,
              labels: ['En', 'Ar'],
              activeFgColor: Colors.black,
              activeBgColors: [
                [theme.kThirdColor],
                [theme.kThirdColor],
              ],
              initialLabelIndex: CacheHelper.getData(key: isArabicKey) == null
                  ? 0
                  : (CacheHelper.getData(key: isArabicKey) ? 1 : 0),
              onToggle: (index) {
                if (index == 0) {
                  CacheHelper.saveData(key: isArabicKey, value: false);
                  StylishDialog(
                          context: context,
                          alertType: StylishDialogType.INFO,
                          title: Text(S.of(context).languageChanged),
                          content: Text(S.of(context).needToRestart))
                      .show();
                } else {
                  CacheHelper.saveData(key: isArabicKey, value: true);
                  StylishDialog(
                          context: context,
                          alertType: StylishDialogType.INFO,
                          title: Text(S.of(context).languageChanged),
                          content: Text(S.of(context).needToRestart))
                      .show();
                }
              },
            ),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(
              Icons.logout,
              color: Colors.black,
            ),
            title: Text(
              S.of(context).logout,
              style: TextStyle(
                color: Colors.black,
                fontSize: context.screenWidth / 20,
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

class ChangeTheme extends StatelessWidget {
  const ChangeTheme({
    super.key,
    required this.theme,
  });

  final ThemeClass theme;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(
        Icons.style,
        color: Colors.black,
      ),
      title: Text(
        S.of(context).changeTheme,
        style: TextStyle(
          color: Colors.black,
          fontSize: context.screenWidth / 20,
        ),
      ),
      trailing: ToggleSwitch(
        minWidth: context.screenWidth / 10,
        minHeight: context.screenHeight / 20,
        // initialLabelIndex: theme.isDarkMode ? 1 : 0,
        totalSwitches: 2,
        // labels: const ['Light', 'Dark'],
        icons: [
          Icons.wb_sunny,
          Icons.nightlight,
        ],
        inactiveBgColor: theme.hintText,

        activeFgColor: Colors.black,
        activeBgColors: [
          [theme.kThirdColor],
          [theme.kThirdColor],
        ],
        initialLabelIndex: CacheHelper.getData(key: isDarkModeKey) == null
            ? 0
            : (CacheHelper.getData(key: isDarkModeKey) ? 1 : 0),
        onToggle: (index) {
          if (index == 0) {
            CacheHelper.saveData(key: isDarkModeKey, value: false);
            StylishDialog(
                    context: context,
                    alertType: StylishDialogType.INFO,
                    title: Text(S.of(context).themeChanged),
                    content: Text(S.of(context).needToRestart))
                .show();
          } else {
            CacheHelper.saveData(key: isDarkModeKey, value: true);
            StylishDialog(
                    context: context,
                    alertType: StylishDialogType.INFO,
                    title: Text(S.of(context).themeChanged),
                    content: Text(S.of(context).needToRestart))
                .show();
          }
        },
      ),
      onTap: () {},
    );
  }
}
