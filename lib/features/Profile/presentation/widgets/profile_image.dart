import 'dart:developer';

import 'package:flutter/material.dart';

import '../../../../core/constants/cach_keys.dart';
import '../../../../core/services/database/cache_helper.dart';
import '../../../../core/utils/media_query.dart';

class ProfileImage extends StatelessWidget {
  const ProfileImage({
    super.key,
    required this.imageUrl,
  });
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    log('imageUrl: ${CacheHelper.getData(key: imageUrlKey)}');
    return CircleAvatar(
      radius: context.screenWidth / 5,
      backgroundImage: CacheHelper.getData(key: imageUrlKey) == null ||
              CacheHelper.getData(key: imageUrlKey) == ''
          ? const AssetImage('assets/images/avatar.png')
          : NetworkImage(CacheHelper.getData(key: imageUrlKey)),
    );
  }
}
