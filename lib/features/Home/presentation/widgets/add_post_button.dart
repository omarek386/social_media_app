import 'package:easy_learn/core/constants/cach_keys.dart';
import 'package:easy_learn/core/router/routes.dart';
import 'package:easy_learn/core/services/database/cache_helper.dart';
import 'package:easy_learn/core/utils/utils.dart';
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
            radius: ScreenSize.width / 10,
            backgroundImage:
                NetworkImage(CacheHelper.getData(key: imageUrlKey)),
          ),
          Positioned(
            right: ScreenSize.width / 20,
            bottom: -ScreenSize.width / 20,
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).pushNamed(Routes.addPost);
              },
              child: Container(
                width: ScreenSize.width / 1.5,
                height: ScreenSize.height / 15,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: kSecondaryColor,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(ScreenSize.width / 20),
                    bottomRight: Radius.circular(ScreenSize.width / 20),
                    topRight: Radius.circular(ScreenSize.width / 20),
                  ),
                ),
                child: Text(
                  'What\'s on your mind?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: ScreenSize.width / 20,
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
