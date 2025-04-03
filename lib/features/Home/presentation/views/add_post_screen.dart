import 'package:easy_learn/generated/l10n.dart';

import '../../../../core/utils/media_query.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/custom_button.dart';
import '../../../../core/utils/utils.dart';
import '../cubit/post_cubit.dart';
import '../widgets/add_image_button_to_post.dart';
import '../widgets/add_post_field.dart';
import '../widgets/show_post_image.dart';

class AddPostScreen extends StatefulWidget {
  const AddPostScreen({super.key, required this.theme});
  final ThemeClass theme;

  @override
  AddPostScreenState createState() => AddPostScreenState();
}

class AddPostScreenState extends State<AddPostScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.theme.kBGColor,
      appBar: AppBar(
        backgroundColor: widget.theme.kBGColor,
        title: Text(
          S.of(context).createNewPost,
          style: TextStyle(
            fontFamily: kHeaderfont,
            fontSize: context.screenWidth / 15,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocConsumer<PostCubit, PostState>(
        listener: (context, state) {
          if (state is PostUploadSuccess) {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(S.of(context).uploadedPostSuccess),
                backgroundColor: Colors.green,
              ),
            );
          } else if (state is PostUploadError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          return ModalProgressHUD(
            inAsyncCall: state is PostUploadLoading,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: context.read<PostCubit>().formKey,
                child: Column(
                  children: [
                    context.read<PostCubit>().postImage != null
                        // ignore: prefer_const_constructors
                        ? ShowPostImage()
                        : const SizedBox(),
                    // Content Field
                    const AddPostField(),
                    const SizedBox(height: 20),
                    const AddImageButtonToPost(),
                    const SizedBox(height: 20),
                    CustomButton(
                        theme: widget.theme,
                        text: S.of(context).share,
                        onTap: () {
                          context.read<PostCubit>().addPost();
                        })
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
