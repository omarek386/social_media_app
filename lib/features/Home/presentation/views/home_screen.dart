import 'package:easy_learn/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/media_query.dart';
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
        centerTitle: true,
        backgroundColor: theme.kBGColor,
        title: Text(
          S.of(context).homeScreen,
          style: TextStyle(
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
            horizontal: context.screenWidth / 30,
            vertical: context.screenHeight / 80,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AddPostButton(
                theme: theme,
              ),
              SizedBox(
                height: context.screenHeight / 20,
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
                      ),
                    );
                  } else {
                    return ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        return PostView(
                          theme: theme,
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
