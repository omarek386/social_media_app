import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/utils.dart';
import 'package:flutter/material.dart';

import '../cubit/post_cubit.dart';

class LikeAndCommentWIdget extends StatefulWidget {
  const LikeAndCommentWIdget({
    super.key,
    required this.likeCount,
    required this.commentCount,
    required this.postID,
  });
  final int likeCount;
  final int commentCount;
  final String postID;

  @override
  State<LikeAndCommentWIdget> createState() => _LikeAndCommentWIdgetState();
}

class _LikeAndCommentWIdgetState extends State<LikeAndCommentWIdget> {
  bool isLiked = false;
  isPostLiked() async {
    isLiked = await BlocProvider.of<PostCubit>(context).isPostLiked(
      postID: widget.postID,
    );
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    isPostLiked();
  }

  @override
  Widget build(BuildContext context) {
    int likeCount = widget.likeCount;
    return Row(
      children: [
        IconButton(
          onPressed: () {
            setState(() {
              isLiked = !isLiked;
              if (isLiked) {
                likeCount++;
                BlocProvider.of<PostCubit>(context)
                    .addLike(postID: widget.postID, likes: likeCount);
              } else {
                likeCount--;
                BlocProvider.of<PostCubit>(context)
                    .unlikePost(postID: widget.postID, likes: likeCount);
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
        const Icon(
          Icons.comment,
          color: Colors.white,
        ),
        SizedBox(
          width: ScreenSize.width / 60,
        ),
        Text(
          widget.commentCount.toString(),
          style: TextStyle(
            color: Colors.white,
            fontSize: ScreenSize.width / 25,
          ),
        ),
      ],
    );
  }
}
