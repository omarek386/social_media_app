import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/utils.dart';
import '../cubit/post_cubit.dart';
import '../widgets/add_post_button.dart';
import '../widgets/home_screen_drawer.dart';
import '../widgets/post_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.theme});
  final ThemeClass theme;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: theme.kBGColor,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        backgroundColor: theme.kBGColor,
        title: Text(
          'Home screen',
          style: TextStyle(
            color: Colors.white,
            fontSize: 25.sp,
            fontFamily: kHeaderfont,
          ),
        ),
      ),
      drawer: HomeScreenDrawer(
        theme: theme,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: ScreenUtil.defaultSize.width / 30,
            vertical: ScreenUtil.defaultSize.height / 80,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AddPostButton(
                theme: theme,
              ),
              SizedBox(
                height: ScreenUtil.defaultSize.height / 20,
              ),
              const Divider(),
              StreamBuilder(
                stream: context.read<PostCubit>().getPostList(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  } else if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        'Error: ${snapshot.error}',
                        style: const TextStyle(color: Colors.white),
                      ),
                    );
                  } else {
                    return ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        return PostView(
                          postModel: snapshot.data![index],
                        );
                      },
                    );
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
