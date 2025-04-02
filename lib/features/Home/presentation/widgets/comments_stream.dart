import 'package:easy_learn/core/themes/theme_class.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../data/post_model.dart';
import '../cubit/post_cubit.dart';

class CommentsStream extends StatelessWidget {
  const CommentsStream({
    super.key,
    required this.theme,
    required this.postModel,
  });
  final ThemeClass theme;

  final PostModel postModel;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: context.read<PostCubit>().getComments(postID: postModel.postID),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(
            child: Text(
              'write the first comment xD ',
              style: TextStyle(
                fontSize: ScreenUtil.defaultSize.width / 25,
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        }
        return ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: snapshot.data!.length,
          itemBuilder: (context, index) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: ScreenUtil.defaultSize.width / 15,
                      backgroundImage:
                          NetworkImage(snapshot.data![index].commentByImageUrl),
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
                            text: '${snapshot.data![index].commentBy} ',
                            style: TextStyle(
                              fontSize: ScreenUtil.defaultSize.width / 20,
                              fontWeight: FontWeight.normal,
                              color: theme.inputTextColor,
                            ),
                          ),
                          WidgetSpan(
                            child: SizedBox(
                                width: ScreenUtil.defaultSize.width / 3),
                          ),
                          TextSpan(
                            text: snapshot.data![index].commentByRole,
                            style: TextStyle(
                              color: theme.hintText,
                              fontSize: ScreenUtil.defaultSize.width / 35,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      'added on ${DateFormat('MMM d, yyyy').format(snapshot.data![index].createdAt)}',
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
                        snapshot.data![index].commentText,
                        style: TextStyle(
                          fontSize: ScreenUtil.defaultSize.width / 25,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: ScreenUtil.defaultSize.height / 120,
                    ),
                  ],
                ),
              ],
            );
          },
        );
      },
    );
  }
}
