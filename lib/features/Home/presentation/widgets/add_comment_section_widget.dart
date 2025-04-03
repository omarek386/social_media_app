import 'package:easy_learn/generated/l10n.dart';

import '../../../../core/utils/media_query.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/themes/theme_class.dart';
import '../../data/post_model.dart';
import '../cubit/post_cubit.dart';

class AddCommentSectionWidget extends StatelessWidget {
  const AddCommentSectionWidget({
    super.key,
    required this.postModel,
    required this.theme,
  });

  final PostModel postModel;
  final ThemeClass theme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).comments,
          style: TextStyle(
            fontSize: context.screenWidth / 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(
          height: context.screenHeight / 120,
        ),
        TextField(
          controller: context.read<PostCubit>().commentController,
          maxLines: 2,
          style: TextStyle(
            fontSize: context.screenWidth / 25,
          ),
          cursorColor: theme.kPrimaryColor,
          decoration: InputDecoration(
            hintText: S.of(context).addComment,
            hintStyle: TextStyle(
              color: theme.hintText,
              fontSize: context.screenWidth / 25,
            ),
            border: InputBorder.none,
            contentPadding:
                EdgeInsets.symmetric(vertical: context.screenHeight / 80),
            suffixIcon: IconButton(
              icon: Icon(
                Icons.send,
                color: theme.kPrimaryColor,
              ),
              onPressed: () {
                context.read<PostCubit>().addComment(
                      postID: postModel.postID,
                    );
              },
            ),
          ),
        ),
      ],
    );
  }
}
