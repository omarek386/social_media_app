import 'package:flutter/material.dart';

import '../../../../core/utils/media_query.dart';

class ProfileImage extends StatelessWidget {
  const ProfileImage({
    super.key,
    required this.imageUrl,
  });
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: context.screenWidth / 5,
      backgroundImage: imageUrl == null
          ? const AssetImage(
              "assets/images/avatar.png",
            )
          : NetworkImage(imageUrl!),
    );
  }
}
