import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:stylish_dialog/stylish_dialog.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/utils/custom_button.dart';
import '../../../../core/utils/utils.dart';
import '../../../Authentication/presentation/widgets/normal_textfield.dart';
import '../../../Authentication/presentation/widgets/radio_type.dart';
import '../../../Authentication/presentation/widgets/secret_textfield.dart';
import '../cubit/profile_cubit.dart';
import '../widgets/update_image.dart';

class UpdateUserProfile extends StatefulWidget {
  const UpdateUserProfile({super.key});

  @override
  State<UpdateUserProfile> createState() => _UpdateUserProfileState();
}

class _UpdateUserProfileState extends State<UpdateUserProfile> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is ProfileUpdateSuccess) {
          Navigator.pushReplacementNamed(context, Routes.home);
          StylishDialog(
            context: context,
            alertType: StylishDialogType.SUCCESS,
            title: const Text('Success'),
            content: const Text('You have successfully updated your profile'),
          ).show();
        } else if (state is ProfileUpdateFailed) {
          StylishDialog(
            context: context,
            alertType: StylishDialogType.ERROR,
            title: Text(state.message),
            content: Text(state.message),
          ).show();
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: state is ProfileUpdateLoading,
          //  || state is AuthPickImageLoading,
          progressIndicator: const CircularProgressIndicator(
            color: kPrimaryColor,
          ),
          child: Scaffold(
            backgroundColor: kBGColor,
            body: Padding(
              padding: EdgeInsets.only(
                left: ScreenUtil.defaultSize.width / 30,
                right: ScreenUtil.defaultSize.width / 30,
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // ignore: prefer_const_constructors
                      UpdateImage(),
                      SizedBox(
                        height: ScreenUtil.defaultSize.height / 15,
                      ),
                      // ignore: prefer_const_constructors
                      // SignupImage(),
                      SizedBox(
                        height: ScreenUtil.defaultSize.height / 30,
                      ),
                      //* Update Profile Text
                      Row(
                        children: [
                          Text(
                            "Update Profile",
                            style: TextStyle(
                              color: kPrimaryColor,
                              fontSize: ScreenUtil.defaultSize.width / 10,
                              fontWeight: FontWeight.bold,
                              fontFamily: kHeaderfont,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: ScreenUtil.defaultSize.height / 20,
                      ),
                      //* Name Textfield
                      NormalTextfield(
                        controller: context.read<ProfileCubit>().nameUP,
                        type: TextInputType.name,
                        label: "Name",
                        formKey: context.read<ProfileCubit>().nameKey,
                        hint: "Enter your name",
                        validator: context.read<ProfileCubit>().nameValidator,
                      ),
                      SizedBox(
                        height: ScreenUtil.defaultSize.height / 20,
                      ),
                      //* Phone Textfield
                      NormalTextfield(
                        controller: context.read<ProfileCubit>().phoneUP,
                        type: TextInputType.phone,
                        label: "Phone Number",
                        formKey: context.read<ProfileCubit>().phoneKey,
                        hint: "Enter your phone number",
                        validator:
                            context.read<ProfileCubit>().phoneNumberValidator,
                      ),
                      SizedBox(
                        height: ScreenUtil.defaultSize.height / 20,
                      ),
                      //* Email Textfield
                      SecretTextField(
                        controller: context.read<ProfileCubit>().oldPasswordUP,
                        type: TextInputType.emailAddress,
                        label: "old password",
                        formKey: context.read<ProfileCubit>().oldPasswordkey,
                        hint: "Enter your email",
                        validator:
                            context.read<ProfileCubit>().passwordValidator,
                      ),
                      SizedBox(
                        height: ScreenUtil.defaultSize.height / 20,
                      ),
                      //* Password Textfield
                      SecretTextField(
                        controller: context.read<ProfileCubit>().passwordUP,
                        formKey: context.read<ProfileCubit>().passwordKey,
                        hint: "Enter your password",
                        label: "Password",
                        type: TextInputType.visiblePassword,
                        validator:
                            context.read<ProfileCubit>().passwordValidator,
                      ),
                      SizedBox(
                        height: ScreenUtil.defaultSize.height / 15,
                      ),
                      //* Radio Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          RadioTypeWidget(
                            title: "Student",
                            userType: context.read<ProfileCubit>().userType,
                            onChange: (value) {
                              setState(() {
                                context.read<ProfileCubit>().userType = value;
                              });
                            },
                          ),
                          RadioTypeWidget(
                            title: "Instructor",
                            userType: context.read<ProfileCubit>().userType,
                            onChange: (value) {
                              setState(() {
                                context.read<ProfileCubit>().userType = value;
                              });
                            },
                          ),
                          RadioTypeWidget(
                            title: "Graduated",
                            userType: context.read<ProfileCubit>().userType,
                            onChange: (value) {
                              setState(() {
                                context.read<ProfileCubit>().userType = value;
                              });
                            },
                          ),
                        ],
                      ),
                      SizedBox(
                        height: ScreenUtil.defaultSize.height / 20,
                      ),
                      //* Sign Up Button
                      CustomButton(
                        text: "Sign Up",
                        onTap: () {
                          // First validate form fields
                          if (_formKey.currentState!.validate()) {
                            // Then check if a user type is selected
                            if (context.read<ProfileCubit>().userType == null) {
                              // Show error message if no user type is selected
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Please select a user type'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            } else {
                              // All validations passed, proceed with signup
                              if (context.read<ProfileCubit>().image == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Please select an image'),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              } else {
                                context
                                    .read<ProfileCubit>()
                                    .updateProfileData();
                              }
                            }
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
