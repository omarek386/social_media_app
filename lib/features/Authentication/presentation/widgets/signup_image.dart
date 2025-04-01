import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/themes/theme_class.dart';
import '../cubit/auth_cubit.dart';

class SignupImage extends StatelessWidget {
  const SignupImage({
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
          backgroundImage: context.read<AuthCubit>().image == null
              ? const AssetImage(
                  "assets/images/avatar.png",
                )
              : FileImage(context.read<AuthCubit>().image!),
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
              context.read<AuthCubit>().pickImage();
            },
          ),
        ),
      ],
    );
  }
}
