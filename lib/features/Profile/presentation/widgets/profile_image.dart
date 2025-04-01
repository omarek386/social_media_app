import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter/material.dart';

class ProfileImage extends StatelessWidget {
  const ProfileImage({
    super.key,
    required this.imageUrl,
  });
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: ScreenUtil.defaultSize.width / 5,
      backgroundImage: imageUrl == null
          ? const AssetImage(
              "assets/images/avatar.png",
            )
          : NetworkImage(imageUrl!),
    );
  }
}
