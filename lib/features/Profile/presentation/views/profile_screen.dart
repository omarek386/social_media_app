import 'package:easy_learn/generated/l10n.dart';

import '../../../../core/utils/media_query.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/utils.dart';
import '../cubit/profile_cubit.dart';
import '../widgets/data_box.dart';
import '../widgets/profile_image.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, required this.theme});
  final ThemeClass theme;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    context.read<ProfileCubit>().getProfileData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.theme.kBGColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        backgroundColor: widget.theme.kBGColor,
        title: Text(
          S.of(context).profile,
          style: TextStyle(
            fontSize: 25.sp,
            fontFamily: kHeaderfont,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              context.read<ProfileCubit>().signOut();
              Navigator.pushReplacementNamed(context, Routes.login);
            },
            icon: Icon(
              Icons.exit_to_app,
              size: context.screenWidth / 15,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.screenWidth / 20),
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            if (state is ProfileLoading || state is ProfileSignOutLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else if (state is ProfileError) {
              return Center(
                child: Text(state.message),
              );
            } else if (state is ProfileLoaded) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ProfileImage(imageUrl: state.profileModel.imageUrl),
                  DataBox(
                    text: state.profileModel.name,
                    theme: widget.theme,
                  ),
                  DataBox(
                    text: state.profileModel.email,
                    theme: widget.theme,
                  ),
                  DataBox(
                    text: state.profileModel.phone,
                    theme: widget.theme,
                  ),
                  DataBox(
                    text: state.profileModel.address,
                    theme: widget.theme,
                  ),
                ],
              );
            } else {
              return Container();
            }
          },
        ),
      ),
    );
  }
}
