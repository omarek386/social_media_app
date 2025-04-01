import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../cubit/post_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ShowPostImage extends StatelessWidget {
  const ShowPostImage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: ScreenUtil.defaultSize.height / 3,
      width: ScreenUtil.defaultSize.width,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: FileImage(context.read<PostCubit>().postImage!),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
