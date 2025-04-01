import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/cach_keys.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/services/database/cache_helper.dart';
import '../../../../core/utils/utils.dart';
import 'package:flutter/material.dart';

class AddPostButton extends StatelessWidget {
  const AddPostButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          CircleAvatar(
            radius: ScreenUtil.defaultSize.width / 10,
            backgroundImage:
                NetworkImage(CacheHelper.getData(key: imageUrlKey)),
          ),
          Positioned(
            right: ScreenUtil.defaultSize.width / 20,
            bottom: -ScreenUtil.defaultSize.width / 20,
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).pushNamed(Routes.addPost);
              },
              child: Container(
                width: ScreenUtil.defaultSize.width / 1.5,
                height: ScreenUtil.defaultSize.height / 15,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: kSecondaryColor,
                  borderRadius: BorderRadius.only(
                    bottomLeft:
                        Radius.circular(ScreenUtil.defaultSize.width / 20),
                    bottomRight:
                        Radius.circular(ScreenUtil.defaultSize.width / 20),
                    topRight:
                        Radius.circular(ScreenUtil.defaultSize.width / 20),
                  ),
                ),
                child: Text(
                  'What\'s on your mind?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: ScreenUtil.defaultSize.width / 20,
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
