import 'package:easy_learn/generated/l10n.dart';

import '../../../../core/utils/media_query.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/post_cubit.dart';

class AddImageButtonToPost extends StatelessWidget {
  const AddImageButtonToPost({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<PostCubit>().imagePick();
      },
      child: Row(
        children: [
          Icon(Icons.image, size: context.screenWidth / 15),
          const SizedBox(width: 10),
          Text(S.of(context).selectImage,
              style: TextStyle(fontSize: context.screenWidth / 23)),
        ],
      ),
    );
  }
}
