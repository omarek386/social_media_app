import 'package:easy_learn/core/themes/theme_class.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../data/post_model.dart';
import 'like_and_comment_w_idget.dart';

class PostView extends StatelessWidget {
  const PostView({super.key, required this.postModel, required this.theme});
  final PostModel postModel;
  final ThemeClass theme;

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
                  radius: ScreenUtil.defaultSize.width / 15,
                  backgroundImage: NetworkImage(postModel.userImageUrl),
                ),
              ],
            ),
            SizedBox(
              width: ScreenUtil.defaultSize.width / 60,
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
                          fontSize: ScreenUtil.defaultSize.width / 20,
                          fontWeight: FontWeight.bold,
                          color: theme.inputTextColor,
                        ),
                      ),
                      WidgetSpan(
                        child:
                            SizedBox(width: ScreenUtil.defaultSize.width / 3),
                      ),
                      TextSpan(
                        text: postModel.userRole,
                        style: TextStyle(
                          color: theme.hintText,
                          fontSize: ScreenUtil.defaultSize.width / 30,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  'Posted on ${DateFormat('MMM d, yyyy').format(postModel.createdAt)}',
                  style: TextStyle(
                    color: theme.hintText,
                    fontSize: ScreenUtil.defaultSize.width / 25,
                  ),
                ),
                SizedBox(
                  height: ScreenUtil.defaultSize.height / 120,
                ),
                SizedBox(
                  width: ScreenUtil.defaultSize.width / 1.5,
                  child: Text(
                    postModel.content,
                    style: TextStyle(
                      fontSize: ScreenUtil.defaultSize.width / 25,
                    ),
                  ),
                ),
                SizedBox(
                  height: ScreenUtil.defaultSize.height / 120,
                ),
                if (postModel.imageUrl != '')
                  Image.network(
                    postModel.imageUrl,
                    width: ScreenUtil.defaultSize.width / 1.5,
                    fit: BoxFit.cover,
                  ),
                SizedBox(
                  height: ScreenUtil.defaultSize.height / 120,
                ),
                LikeAndCommentWIdget(
                  postModel: postModel,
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
