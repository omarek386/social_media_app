import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
          'Comments :',
          style: TextStyle(
            color: Colors.white,
            fontSize: ScreenUtil.defaultSize.width / 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(
          height: ScreenUtil.defaultSize.height / 120,
        ),
        TextField(
          controller: context.read<PostCubit>().commentController,
          maxLines: 2,
          style: TextStyle(
            color: Colors.white,
            fontSize: ScreenUtil.defaultSize.width / 25,
          ),
          cursorColor: theme.kPrimaryColor,
          decoration: InputDecoration(
            hintText: 'Add a comment',
            hintStyle: TextStyle(
              color: Colors.grey.shade300,
              fontSize: ScreenUtil.defaultSize.width / 25,
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(
                vertical: ScreenUtil.defaultSize.height / 80),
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
