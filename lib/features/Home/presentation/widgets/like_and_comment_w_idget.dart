import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/utils/media_query.dart';
import '../../domain/entities/post.dart';
import '../cubit/post_cubit.dart';

class LikeAndCommentWIdget extends StatefulWidget {
  const LikeAndCommentWIdget({
    super.key,
    required this.postModel,
  });
  final Post postModel;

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
            color: isLiked ? Colors.red : null,
          ),
        ),
        SizedBox(
          width: context.screenWidth / 60,
        ),
        Text(
          likeCount.toString(),
          style: TextStyle(
            fontSize: context.screenWidth / 25,
          ),
        ),
        SizedBox(
          width: context.screenWidth / 10,
        ),
        IconButton(
          icon: const Icon(
            Icons.comment,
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
          width: context.screenWidth / 60,
        ),
        Text(
          widget.postModel.comments.toString(),
          style: TextStyle(
            fontSize: context.screenWidth / 25,
          ),
        ),
      ],
    );
  }
}
