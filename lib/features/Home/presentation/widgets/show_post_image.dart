import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/media_query.dart';
import '../cubit/post_cubit.dart';

class ShowPostImage extends StatelessWidget {
  const ShowPostImage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.screenHeight / 3,
      width: context.screenWidth,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: FileImage(context.read<PostCubit>().postImage!),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
