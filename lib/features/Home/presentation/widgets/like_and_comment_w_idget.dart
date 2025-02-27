import 'package:easy_learn/core/utils/utils.dart';
import 'package:flutter/material.dart';

class LikeAndCommentWIdget extends StatelessWidget {
  const LikeAndCommentWIdget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.favorite_border_outlined,
          color: Colors.white,
        ),
        SizedBox(
          width: ScreenSize.width / 60,
        ),
        Text(
          '12',
          style: TextStyle(
            color: Colors.white,
            fontSize: ScreenSize.width / 25,
          ),
        ),
        SizedBox(
          width: ScreenSize.width / 10,
        ),
        Icon(
          Icons.comment,
          color: Colors.white,
        ),
        SizedBox(
          width: ScreenSize.width / 60,
        ),
        Text(
          '12',
          style: TextStyle(
            color: Colors.white,
            fontSize: ScreenSize.width / 25,
          ),
        ),
      ],
    );
  }
}
