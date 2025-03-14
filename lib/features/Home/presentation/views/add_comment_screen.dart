import 'package:easy_learn/features/Home/presentation/cubit/post_cubit.dart';
import 'package:easy_learn/features/Home/presentation/widgets/add_comment_section_widget.dart';
import 'package:easy_learn/features/Home/presentation/widgets/comments_stream.dart';
import 'package:easy_learn/features/Home/presentation/widgets/view_post.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../../../../core/utils/utils.dart';
import '../../data/post_model.dart';

class AddCommentScreen extends StatelessWidget {
  const AddCommentScreen({super.key, required this.postModel});
  final PostModel postModel;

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
            const SnackBar(
              content: Text('Comment added successfully'),
              backgroundColor: kPrimaryColor,
            ),
          );
        }
      },
      child: ModalProgressHUD(
        inAsyncCall: context.watch<PostCubit>().state is PostCommentLoading,
        child: Scaffold(
          backgroundColor: kBGColor,
          appBar: AppBar(
            iconTheme: const IconThemeData(color: Colors.white),
            centerTitle: true,
            backgroundColor: kBGColor,
            title: Text(
              'Add a comment',
              style: TextStyle(
                color: Colors.white,
                fontSize: ScreenSize.width / 15,
                fontFamily: kHeaderfont,
              ),
            ),
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: ScreenSize.width / 30,
              vertical: ScreenSize.height / 80,
            ),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  ViewPost(postModel: postModel),
                  AddCommentSectionWidget(postModel: postModel),
                  CommentsStream(postModel: postModel),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
