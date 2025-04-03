import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../generated/l10n.dart';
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
      decoration: InputDecoration(
        hintText: S.of(context).whatIsOnYourMind,
        hintStyle: const TextStyle(color: Colors.grey),
        border: InputBorder.none,
        alignLabelWithHint: true,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return S.of(context).enterContent;
        }
        return null;
      },
    );
  }
}
