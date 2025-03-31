import 'package:easy_learn/core/constants/cach_keys.dart';
import 'package:easy_learn/core/services/database/cache_helper.dart';
import 'package:easy_learn/features/Profile/presentation/cubit/profile_cubit.dart';

import '../../../../core/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UpdateImage extends StatelessWidget {
  const UpdateImage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: ScreenSize.width / 5,
          backgroundImage: context.read<ProfileCubit>().image == null
              ? NetworkImage(CacheHelper.getData(key: imageUrlKey))
              : FileImage(context.read<ProfileCubit>().image!),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: IconButton(
            style: IconButton.styleFrom(
                shape: const CircleBorder(), backgroundColor: kBGColor),
            icon: Icon(
              Icons.camera_alt,
              color: kPrimaryColor,
              size: ScreenSize.width / 15,
            ),
            onPressed: () {
              context.read<ProfileCubit>().pickImage();
            },
          ),
        ),
      ],
    );
  }
}
