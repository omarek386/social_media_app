import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/utils.dart';
import '../../data/post_model.dart';
import '../cubit/post_cubit.dart';
import '../widgets/add_comment_section_widget.dart';
import '../widgets/comments_stream.dart';
import '../widgets/view_post.dart';

class AddCommentScreen extends StatelessWidget {
  const AddCommentScreen(
      {super.key, required this.postModel, required this.theme});
  final PostModel postModel;
  final ThemeClass theme;

  @override
  Widget build(BuildContext context) {
    return BlocListener<PostCubit, PostState>(
      listener: (context, state) {
        if (state is PostCommentError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        } else if (state is PostCommentAdded) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Comment added successfully'),
              backgroundColor: theme.kPrimaryColor,
            ),
          );
        }
      },
      child: ModalProgressHUD(
        inAsyncCall: context.watch<PostCubit>().state is PostCommentLoading,
        child: Scaffold(
          backgroundColor: theme.kBGColor,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: theme.kBGColor,
            title: Text(
              'Add a comment',
              style: TextStyle(
                fontSize: ScreenUtil.defaultSize.width / 15,
                fontFamily: kHeaderfont,
              ),
            ),
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: ScreenUtil.defaultSize.width / 30,
              vertical: ScreenUtil.defaultSize.height / 80,
            ),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  ViewPost(
                    postModel: postModel,
                    theme: theme,
                  ),
                  AddCommentSectionWidget(
                    postModel: postModel,
                    theme: theme,
                  ),
                  CommentsStream(
                    postModel: postModel,
                    theme: theme,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
