import 'package:easy_learn/core/utils/utils.dart';
import 'package:easy_learn/features/Home/data/post_model.dart';
import 'package:easy_learn/features/Home/presentation/widgets/like_and_comment_w_idget.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PostView extends StatelessWidget {
  const PostView({super.key, required this.postModel});
  final PostModel postModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: ScreenSize.width / 15,
                  backgroundImage: NetworkImage(postModel.userImageUrl),
                ),
              ],
            ),
            SizedBox(
              width: ScreenSize.width / 60,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '${postModel.userName} ',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: ScreenSize.width / 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextSpan(
                        text: postModel.userRole,
                        style: TextStyle(
                          color: Colors.grey.shade300,
                          fontSize: ScreenSize.width / 30,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  'Posted on ${DateFormat('MMM d, yyyy').format(postModel.createdAt)}',
                  style: TextStyle(
                    color: Colors.grey.shade300,
                    fontSize: ScreenSize.width / 25,
                  ),
                ),
                SizedBox(
                  height: ScreenSize.height / 120,
                ),
                SizedBox(
                  width: ScreenSize.width / 1.5,
                  child: Text(
                    postModel.content,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: ScreenSize.width / 25,
                    ),
                  ),
                ),
                SizedBox(
                  height: ScreenSize.height / 120,
                ),
                if (postModel.imageUrl != '')
                  Image.network(
                    postModel.imageUrl,
                    width: ScreenSize.width / 1.5,
                    fit: BoxFit.cover,
                  ),
                SizedBox(
                  height: ScreenSize.height / 120,
                ),
                LikeAndCommentWIdget(
                  likeCount: postModel.likes,
                  commentCount: postModel.comments,
                ),
              ],
            ),
          ],
        ),
        const Divider(),
      ],
    );
  }
}
