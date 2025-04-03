import 'package:easy_learn/generated/l10n.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/cach_keys.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/services/database/cache_helper.dart';
import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/media_query.dart';
import '../../../../core/utils/utils.dart';

class AddPostButton extends StatelessWidget {
  const AddPostButton({
    super.key,
    required this.theme,
  });
  final ThemeClass theme;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          CircleAvatar(
            radius: context.screenWidth / 10,
            backgroundImage:
                NetworkImage(CacheHelper.getData(key: imageUrlKey)),
          ),
          Positioned(
            right: context.screenWidth / 20,
            bottom: -context.screenWidth / 20,
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).pushNamed(Routes.addPost);
              },
              child: Container(
                width: context.screenWidth / 1.5,
                height: context.screenHeight / 15,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: theme.kSecondaryColor,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(context.screenWidth / 20),
                    bottomRight: Radius.circular(context.screenWidth / 20),
                    topRight: Radius.circular(context.screenWidth / 20),
                  ),
                ),
                child: Text(
                  S.of(context).whatIsOnYourMind,
                  style: TextStyle(
                    fontSize: context.screenWidth / 20,
                    fontFamily: kBodyfont,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
