import 'package:easy_learn/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/media_query.dart';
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
              S.of(context).writeFirstComment,
              style: TextStyle(
                fontSize: context.screenWidth / 25,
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
                      radius: context.screenWidth / 15,
                      backgroundImage:
                          NetworkImage(snapshot.data![index].commentByImageUrl),
                    ),
                  ],
                ),
                SizedBox(
                  width: context.screenWidth / 60,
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
                              fontSize: context.screenWidth / 20,
                              fontWeight: FontWeight.normal,
                              color: theme.inputTextColor,
                            ),
                          ),
                          WidgetSpan(
                            child: SizedBox(width: context.screenWidth / 3),
                          ),
                          TextSpan(
                            text: snapshot.data![index].commentByRole,
                            style: TextStyle(
                              color: theme.hintText,
                              fontSize: context.screenWidth / 35,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '${S.of(context).addedOn} ${DateFormat('MMM d, yyyy').format(snapshot.data![index].createdAt)}',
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
                        snapshot.data![index].commentText,
                        style: TextStyle(
                          fontSize: context.screenWidth / 25,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: context.screenHeight / 120,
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
