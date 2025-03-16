import 'package:easy_learn/core/router/routes.dart';
import 'package:easy_learn/features/Home/data/post_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/utils.dart';
import 'package:flutter/material.dart';

import '../cubit/post_cubit.dart';

class LikeAndCommentWIdget extends StatefulWidget {
  const LikeAndCommentWIdget({
    super.key,
    required this.postModel,
  });
  final PostModel postModel;

  @override
  State<LikeAndCommentWIdget> createState() => _LikeAndCommentWIdgetState();
}

class _LikeAndCommentWIdgetState extends State<LikeAndCommentWIdget> {
  bool isLiked = false;
  Future<void> isPostLiked() async {
    isLiked = await BlocProvider.of<PostCubit>(context).isPostLiked(
      postID: widget.postModel.postID,
    );
    setState(() {});
  }

  @override
  void initState() {
    isPostLiked();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    int likeCount = widget.postModel.likes;
    return Row(
      children: [
        IconButton(
          onPressed: () {
            setState(() {
              isLiked = !isLiked;
              if (isLiked) {
                likeCount++;
                BlocProvider.of<PostCubit>(context)
                    .addLike(postID: widget.postModel.postID, likes: likeCount);
              } else {
                likeCount--;
                BlocProvider.of<PostCubit>(context).unlikePost(
                    postID: widget.postModel.postID, likes: likeCount);
              }
            });
          },
          icon: Icon(
            isLiked ? Icons.favorite : Icons.favorite_border,
            color: isLiked ? Colors.red : Colors.white,
          ),
        ),
        SizedBox(
          width: ScreenSize.width / 60,
        ),
        Text(
          likeCount.toString(),
          style: TextStyle(
            color: Colors.white,
            fontSize: ScreenSize.width / 25,
          ),
        ),
        SizedBox(
          width: ScreenSize.width / 10,
        ),
        IconButton(
          icon: const Icon(
            Icons.comment,
            color: Colors.white,
          ),
          onPressed: () {
            Navigator.pushNamed(
              context,
              Routes.addComment,
              arguments: widget.postModel,
            );
          },
        ),
        SizedBox(
          width: ScreenSize.width / 60,
        ),
        Text(
          widget.postModel.comments.toString(),
          style: TextStyle(
            color: Colors.white,
            fontSize: ScreenSize.width / 25,
          ),
        ),
      ],
    );
  }
}
