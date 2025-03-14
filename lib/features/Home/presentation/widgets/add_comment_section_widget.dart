import 'package:easy_learn/core/utils/utils.dart';
import 'package:easy_learn/features/Home/data/post_model.dart';
import 'package:easy_learn/features/Home/presentation/cubit/post_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddCommentSectionWidget extends StatelessWidget {
  const AddCommentSectionWidget({
    super.key,
    required this.postModel,
  });

  final PostModel postModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Comments :',
          style: TextStyle(
            color: Colors.white,
            fontSize: ScreenSize.width / 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(
          height: ScreenSize.height / 120,
        ),
        TextField(
          controller: context.read<PostCubit>().commentController,
          maxLines: 2,
          style: TextStyle(
            color: Colors.white,
            fontSize: ScreenSize.width / 25,
          ),
          cursorColor: kPrimaryColor,
          decoration: InputDecoration(
            hintText: 'Add a comment',
            hintStyle: TextStyle(
              color: Colors.grey.shade300,
              fontSize: ScreenSize.width / 25,
            ),
            border: InputBorder.none,
            contentPadding:
                EdgeInsets.symmetric(vertical: ScreenSize.height / 80),
            suffixIcon: IconButton(
              icon: const Icon(
                Icons.send,
                color: kPrimaryColor,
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
