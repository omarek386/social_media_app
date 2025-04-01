import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/cach_keys.dart';
import '../../../../core/services/database/cache_helper.dart';
import '../../../../core/themes/theme_class.dart';
import '../cubit/profile_cubit.dart';

class UpdateImage extends StatelessWidget {
  const UpdateImage({
    super.key,
    required this.theme,
  });
  final ThemeClass theme;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: ScreenUtil.defaultSize.width / 5,
          backgroundImage: context.read<ProfileCubit>().image == null
              ? NetworkImage(CacheHelper.getData(key: imageUrlKey))
              : FileImage(context.read<ProfileCubit>().image!),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: IconButton(
            style: IconButton.styleFrom(
                shape: const CircleBorder(), backgroundColor: theme.kBGColor),
            icon: Icon(
              Icons.camera_alt,
              color: theme.kPrimaryColor,
              size: ScreenUtil.defaultSize.width / 15,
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
