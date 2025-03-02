import 'package:easy_learn/core/utils/custom_button.dart';
import 'package:easy_learn/core/utils/utils.dart';
import 'package:easy_learn/features/Home/presentation/cubit/post_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class AddPostScreen extends StatefulWidget {
  const AddPostScreen({super.key});

  @override
  AddPostScreenState createState() => AddPostScreenState();
}

class AddPostScreenState extends State<AddPostScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBGColor,
      appBar: AppBar(
        backgroundColor: kBGColor,
        title: Text(
          'Create New Post',
          style: TextStyle(
            color: Colors.white,
            fontFamily: kHeaderfont,
            fontSize: ScreenSize.width / 15,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: BlocConsumer<PostCubit, PostState>(
        listener: (context, state) {
          if (state is PostUploadSuccess) {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Post uploaded successfully'),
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
                        ? Container(
                            height: ScreenSize.height / 3,
                            width: ScreenSize.width,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: FileImage(
                                    context.read<PostCubit>().postImage!),
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                        : const SizedBox(),
                    // Content Field
                    TextFormField(
                      controller: context.read<PostCubit>().contentController,
                      maxLines: 10,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        hintText: 'What\'s on your mind?',
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                        alignLabelWithHint: true,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter some content';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: () {
                        context.read<PostCubit>().imagePick();
                      },
                      child: Row(
                        children: [
                          Icon(Icons.image,
                              color: Colors.white, size: ScreenSize.width / 15),
                          const SizedBox(width: 10),
                          Text('Select Image',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: ScreenSize.width / 23)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    CustomButton(
                        text: 'Share',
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
