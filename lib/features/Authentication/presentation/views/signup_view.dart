import 'package:easy_learn/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:stylish_dialog/stylish_dialog.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/custom_button.dart';
import '../../../../core/utils/media_query.dart';
import '../../../../core/utils/utils.dart';
import '../cubit/auth_cubit.dart';
import '../widgets/normal_textfield.dart';
import '../widgets/radio_type.dart';
import '../widgets/secret_textfield.dart';
import '../widgets/signin_from_signup.dart';
import '../widgets/signup_image.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key, required this.theme});
  final ThemeClass theme;

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSignUpSuccess) {
          StylishDialog(
            context: context,
            alertType: StylishDialogType.SUCCESS,
            title: Text(S.of(context).success),
            content: Text(S.of(context).signUpSuccess),
          ).show();
          Navigator.pushNamed(context, Routes.login);
        } else if (state is AuthSignUpFailed) {
          StylishDialog(
            context: context,
            alertType: StylishDialogType.ERROR,
            title: Text(S.of(context).error),
            content: Text(state.message),
          ).show();
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall:
              state is AuthSignUpLoading || state is AuthPickImageLoading,
          progressIndicator: CircularProgressIndicator(
            color: widget.theme.kPrimaryColor,
          ),
          child: Scaffold(
            backgroundColor: widget.theme.kBGColor,
            body: Padding(
              padding: EdgeInsets.only(
                left: context.screenWidth / 30,
                right: context.screenWidth / 30,
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      SizedBox(
                        height: context.screenHeight / 15,
                      ),
                      // ignore: prefer_const_constructors
                      SignupImage(
                        theme: widget.theme,
                      ),
                      SizedBox(
                        height: context.screenHeight / 30,
                      ),
                      //* Sign Up Text
                      Row(
                        children: [
                          Text(
                            S.of(context).signUp,
                            style: TextStyle(
                              color: widget.theme.kPrimaryColor,
                              fontSize: context.screenWidth / 10,
                              fontWeight: FontWeight.bold,
                              fontFamily: kHeaderfont,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: context.screenHeight / 20,
                      ),
                      //* Name Textfield
                      NormalTextfield(
                        theme: widget.theme,
                        controller: context.read<AuthCubit>().nameUP,
                        type: TextInputType.name,
                        label: S.of(context).name,
                        formKey: context.read<AuthCubit>().nameKey,
                        hint: S.of(context).enterName,
                        validator: context.read<AuthCubit>().nameValidator,
                      ),
                      SizedBox(
                        height: context.screenHeight / 20,
                      ),
                      //* Phone Textfield
                      NormalTextfield(
                        theme: widget.theme,
                        controller: context.read<AuthCubit>().phoneUP,
                        type: TextInputType.phone,
                        label: S.of(context).labelPhone,
                        formKey: context.read<AuthCubit>().phoneKey,
                        hint: S.of(context).hintPhone,
                        validator:
                            context.read<AuthCubit>().phoneNumberValidator,
                      ),
                      SizedBox(
                        height: context.screenHeight / 20,
                      ),
                      //* Email Textfield
                      NormalTextfield(
                        theme: widget.theme,
                        controller: context.read<AuthCubit>().emailUP,
                        type: TextInputType.emailAddress,
                        label: S.of(context).email,
                        formKey: context.read<AuthCubit>().emailKey,
                        hint: S.of(context).hintEmail,
                        validator: context.read<AuthCubit>().emailValidator,
                      ),
                      SizedBox(
                        height: context.screenHeight / 20,
                      ),
                      //* Password Textfield
                      SecretTextField(
                        theme: widget.theme,
                        controller: context.read<AuthCubit>().passwordUP,
                        formKey: context.read<AuthCubit>().passwordKey,
                        hint: S.of(context).hintPassword,
                        label: S.of(context).password,
                        type: TextInputType.visiblePassword,
                        validator: context.read<AuthCubit>().passwordValidator,
                      ),
                      SizedBox(
                        height: context.screenHeight / 15,
                      ),
                      //* Radio Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          RadioTypeWidget(
                            theme: widget.theme,
                            title: S.of(context).student,
                            userType: context.read<AuthCubit>().userType,
                            onChange: (value) {
                              setState(() {
                                context.read<AuthCubit>().userType = value;
                              });
                            },
                          ),
                          RadioTypeWidget(
                            theme: widget.theme,
                            title: S.of(context).instructor,
                            userType: context.read<AuthCubit>().userType,
                            onChange: (value) {
                              setState(() {
                                context.read<AuthCubit>().userType = value;
                              });
                            },
                          ),
                          RadioTypeWidget(
                            theme: widget.theme,
                            title: S.of(context).graduated,
                            userType: context.read<AuthCubit>().userType,
                            onChange: (value) {
                              setState(() {
                                context.read<AuthCubit>().userType = value;
                              });
                            },
                          ),
                        ],
                      ),
                      SizedBox(
                        height: context.screenHeight / 20,
                      ),
                      //* Sign Up Button
                      CustomButton(
                        theme: widget.theme,
                        text: S.of(context).signUp,
                        onTap: () {
                          // First validate form fields
                          if (_formKey.currentState!.validate()) {
                            // Then check if a user type is selected
                            if (context.read<AuthCubit>().userType == null) {
                              // Show error message if no user type is selected
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(S.of(context).selectUserError),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            } else {
                              // All validations passed, proceed with signup
                              if (context.read<AuthCubit>().image == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content:
                                        Text(S.of(context).selectImageError),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              } else {
                                context.read<AuthCubit>().signUp();
                              }
                            }
                          }
                        },
                      ),
                      SizedBox(
                        height: context.screenHeight / 20,
                      ),
                      SigninFromSignup(
                        theme: widget.theme,
                      ),
                      SizedBox(
                        height: context.screenHeight / 20,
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
