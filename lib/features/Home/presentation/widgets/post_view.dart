import '../../../../generated/l10n.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/media_query.dart';
import '../../../../core/themes/theme_class.dart';
import 'package:flutter/material.dart';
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
                  radius: context.screenWidth / 15,
                  backgroundImage: postModel.userImageUrl == ''
                      ? const AssetImage('assets/images/avatar.png')
                      : NetworkImage(postModel.userImageUrl),
                ),
              ],
            ),
            SizedBox(
              width: context.screenWidth / 60,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 20.h,
                  width: context.screenWidth / 1.3,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        postModel.userName,
                        style: TextStyle(
                          fontSize: context.screenWidth / 20,
                          fontWeight: FontWeight.bold,
                          color: theme.inputTextColor,
                        ),
                      ),
                      Text(
                        postModel.userRole,
                        style: TextStyle(
                          color: theme.hintText,
                          fontSize: context.screenWidth / 30,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${S.of(context).postedOn} ${DateFormat('MMM d, yyyy').format(postModel.createdAt)}',
                  style: TextStyle(
                    color: theme.hintText,
                    fontSize: context.screenWidth / 25,
                  ),
                ),
                SizedBox(
                  height: context.screenHeight / 120,
                ),
                SizedBox(
                  width: context.screenWidth / 1.5,
                  child: Text(
                    postModel.content,
                    style: TextStyle(
                      fontSize: context.screenWidth / 25,
                    ),
                  ),
                ),
                SizedBox(
                  height: context.screenHeight / 120,
                ),
                if (postModel.imageUrl != '')
                  Image.network(
                    postModel.imageUrl,
                    width: context.screenWidth / 1.5,
                    fit: BoxFit.cover,
                  ),
                SizedBox(
                  height: context.screenHeight / 120,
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
