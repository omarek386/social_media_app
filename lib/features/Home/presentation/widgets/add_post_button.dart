import 'package:flutter/material.dart';

import '../../../../core/constants/cach_keys.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/services/database/cache_helper.dart';
import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/media_query.dart';
import '../../../../core/utils/utils.dart';
import '../../../../generated/l10n.dart';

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
            backgroundImage: CacheHelper.getData(key: imageUrlKey) == null ||
                    CacheHelper.getData(key: imageUrlKey) == ''
                ? const AssetImage('assets/images/avatar.png')
                : NetworkImage(CacheHelper.getData(key: imageUrlKey)),
          ),
          Positioned(
            right: !isArabic() ? context.screenWidth / 20 : null,
            bottom: -context.screenWidth / 20,
            left: isArabic() ? context.screenWidth / 20 : null,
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
                  borderRadius: !isArabic()
                      ? BorderRadius.only(
                          bottomLeft: Radius.circular(context.screenWidth / 20),
                          bottomRight:
                              Radius.circular(context.screenWidth / 20),
                          topRight: Radius.circular(context.screenWidth / 20),
                        )
                      : BorderRadius.only(
                          bottomLeft: Radius.circular(context.screenWidth / 20),
                          bottomRight:
                              Radius.circular(context.screenWidth / 20),
                          topLeft: Radius.circular(context.screenWidth / 20),
                        ),
                ),
                child: Text(
                  S.of(context).whatIsOnYourMind,
                  style: TextStyle(
                    color: const Color(0xffBBE1FA),
                    fontSize: context.screenWidth / 20,
                    fontFamily: kBodyfont,
                    fontWeight: FontWeight.w600,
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
