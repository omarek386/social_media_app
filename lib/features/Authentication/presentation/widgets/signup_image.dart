import '../../../../core/utils/utils.dart';
import '../cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupImage extends StatelessWidget {
  const SignupImage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: ScreenSize.width / 5,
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
                shape: const CircleBorder(), backgroundColor: kBGColor),
            icon: Icon(
              Icons.camera_alt,
              color: kPrimaryColor,
              size: ScreenSize.width / 15,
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
