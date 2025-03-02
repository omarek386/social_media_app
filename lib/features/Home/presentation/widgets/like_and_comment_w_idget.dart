import 'package:easy_learn/core/utils/utils.dart';
import 'package:flutter/material.dart';

class LikeAndCommentWIdget extends StatelessWidget {
  const LikeAndCommentWIdget({
    super.key,
    required this.likeCount,
    required this.commentCount,
  });
  final int likeCount;
  final int commentCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.favorite_border_outlined,
          color: Colors.white,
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
          commentCount.toString(),
          style: TextStyle(
            color: Colors.white,
            fontSize: ScreenSize.width / 25,
          ),
        ),
      ],
    );
  }
}
