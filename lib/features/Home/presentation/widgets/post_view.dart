import 'package:easy_learn/core/utils/utils.dart';
import 'package:easy_learn/features/Home/presentation/widgets/like_and_comment_w_idget.dart';
import 'package:flutter/material.dart';

class PostView extends StatelessWidget {
  const PostView({
    super.key,
  });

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
                  backgroundImage: AssetImage(kLogoIcon),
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
                        text: 'User Name ',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: ScreenSize.width / 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextSpan(
                        text: 'Role',
                        style: TextStyle(
                          color: Colors.grey.shade300,
                          fontSize: ScreenSize.width / 25,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  'Posted on 12/12/2021',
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
                    'Post Description this is a post description : this is a post description asfasf asfadgsdgsdfsdg sdgf sdg sdfs dg sdf sdf sd f',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: ScreenSize.width / 25,
                    ),
                  ),
                ),
                SizedBox(
                  height: ScreenSize.height / 120,
                ),
                Image.network(
                  'https://buffer.com/resources/content/images/2025/01/Best-Time-To-post-on-Instagram-cover.png',
                  width: ScreenSize.width / 1.5,
                  fit: BoxFit.cover,
                ),
                SizedBox(
                  height: ScreenSize.height / 120,
                ),
                LikeAndCommentWIdget(),
              ],
            ),
          ],
        ),
        Divider(),
      ],
    );
  }
}
