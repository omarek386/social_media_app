import '../../../../core/utils/utils.dart';
import '../cubit/post_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddImageButtonToPost extends StatelessWidget {
  const AddImageButtonToPost({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<PostCubit>().imagePick();
      },
      child: Row(
        children: [
          Icon(Icons.image, color: Colors.white, size: ScreenSize.width / 15),
          const SizedBox(width: 10),
          Text('Select Image',
              style: TextStyle(
                  color: Colors.white, fontSize: ScreenSize.width / 23)),
        ],
      ),
    );
  }
}
