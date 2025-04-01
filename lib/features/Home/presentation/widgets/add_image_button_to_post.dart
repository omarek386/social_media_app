import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../cubit/post_cubit.dart';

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
          Icon(Icons.image,
              color: Colors.white, size: ScreenUtil.defaultSize.width / 15),
          const SizedBox(width: 10),
          Text('Select Image',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: ScreenUtil.defaultSize.width / 23)),
        ],
      ),
    );
  }
}
