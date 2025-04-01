import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/post_cubit.dart';

class AddPostField extends StatelessWidget {
  const AddPostField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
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
    );
  }
}
