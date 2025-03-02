import 'package:easy_learn/features/Home/presentation/cubit/post_cubit.dart';
import 'package:easy_learn/features/Home/presentation/widgets/add_post_button.dart';
import 'package:easy_learn/features/Home/presentation/widgets/post_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/repo/app_repo.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/utils/utils.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBGColor,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        backgroundColor: kBGColor,
        title: Text(
          'Home screen',
          style: TextStyle(
            color: Colors.white,
            fontSize: ScreenSize.width / 15,
            fontFamily: kHeaderfont,
          ),
        ),
      ),
      drawer: Drawer(
        backgroundColor: kPrimaryColor,
        child: ListView(
          children: [
            DrawerHeader(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    kLogoIcon,
                    height: ScreenSize.height / 10,
                  ),
                  Text(
                    'User Name',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: ScreenSize.width / 20,
                      fontFamily: kHeaderfont,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(
                Icons.edit,
                color: Colors.black,
              ),
              title: Text(
                'Edit Profile',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: ScreenSize.width / 20,
                ),
              ),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(
                Icons.style,
                color: Colors.black,
              ),
              title: Text(
                'change Theme',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: ScreenSize.width / 20,
                ),
              ),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(
                Icons.logout,
                color: Colors.black,
              ),
              title: Text(
                'Logout',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: ScreenSize.width / 20,
                ),
              ),
              onTap: () async {
                await AppRepo().signOut();
                if (context.mounted) {
                  Navigator.of(context).pushReplacementNamed(Routes.login);
                }
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: ScreenSize.width / 30,
            vertical: ScreenSize.height / 80,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const AddPostButton(),
              SizedBox(
                height: ScreenSize.height / 20,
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
                      child: Text('Error: ${snapshot.error}'),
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
