import '../../../../core/router/routes.dart';
import '../../../../core/utils/custom_button.dart';
import '../../../../core/utils/utils.dart';
import '../cubit/auth_cubit.dart';
import '../widgets/normal_textfield.dart';
import '../widgets/radio_type.dart';
import '../widgets/secret_textfield.dart';
import '../widgets/signin_from_signup.dart';
import '../widgets/signup_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:stylish_dialog/stylish_dialog.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});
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
            title: Text('Success'),
            content: Text('You have successfully signed in'),
          ).show();
          Navigator.pushNamed(context, Routes.login);
        } else if (state is AuthSignUpFailed) {
          StylishDialog(
            context: context,
            alertType: StylishDialogType.ERROR,
            title: Text('Error'),
            content: Text(state.message),
          ).show();
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall:
              state is AuthSignUpLoading || state is AuthPickImageLoading,
          progressIndicator: CircularProgressIndicator(
            color: kPrimaryColor,
          ),
          child: Scaffold(
            backgroundColor: kBGColor,
            body: Padding(
              padding: EdgeInsets.only(
                left: ScreenSize.width / 30,
                right: ScreenSize.width / 30,
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      SizedBox(
                        height: ScreenSize.height / 15,
                      ),
                      SignupImage(),
                      SizedBox(
                        height: ScreenSize.height / 30,
                      ),
                      //* Sign Up Text
                      Row(
                        children: [
                          Text(
                            "Sign UP",
                            style: TextStyle(
                              color: kPrimaryColor,
                              fontSize: ScreenSize.width / 10,
                              fontWeight: FontWeight.bold,
                              fontFamily: kHeaderfont,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: ScreenSize.height / 20,
                      ),
                      //* Name Textfield
                      NormalTextfield(
                        controller: context.read<AuthCubit>().nameUP,
                        type: TextInputType.name,
                        label: "Name",
                        formKey: context.read<AuthCubit>().nameKey,
                        hint: "Enter your name",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your name';
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: ScreenSize.height / 20,
                      ),
                      //* Phone Textfield
                      NormalTextfield(
                        controller: context.read<AuthCubit>().phoneUP,
                        type: TextInputType.phone,
                        label: "Phone Number",
                        formKey: context.read<AuthCubit>().phoneKey,
                        hint: "Enter your phone number",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your phone number';
                          }
                          final phoneRegExp = RegExp(r'^\d{10,15}$');
                          if (!phoneRegExp.hasMatch(value)) {
                            return 'Please enter a valid phone number';
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: ScreenSize.height / 20,
                      ),
                      //* Email Textfield
                      NormalTextfield(
                        controller: context.read<AuthCubit>().emailUP,
                        type: TextInputType.emailAddress,
                        label: "Email",
                        formKey: context.read<AuthCubit>().emailKey,
                        hint: "Enter your email",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          final emailRegExp = RegExp(
                            r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                          );
                          if (!emailRegExp.hasMatch(value)) {
                            return 'Please enter a valid email address';
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: ScreenSize.height / 20,
                      ),
                      //* Password Textfield
                      SecretTextField(
                        controller: context.read<AuthCubit>().passwordUP,
                        formKey: context.read<AuthCubit>().passwordKey,
                        hint: "Enter your password",
                        label: "Password",
                        type: TextInputType.visiblePassword,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a password';
                          }
                          if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: ScreenSize.height / 15,
                      ),
                      //* Radio Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          RadioTypeWidget(
                            title: "Student",
                            userType: context.read<AuthCubit>().userType,
                            onChange: (value) {
                              setState(() {
                                context.read<AuthCubit>().userType = value;
                              });
                            },
                          ),
                          RadioTypeWidget(
                            title: "Instructor",
                            userType: context.read<AuthCubit>().userType,
                            onChange: (value) {
                              setState(() {
                                context.read<AuthCubit>().userType = value;
                              });
                            },
                          ),
                          RadioTypeWidget(
                            title: "Graduated",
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
                        height: ScreenSize.height / 20,
                      ),
                      //* Sign Up Button
                      CustomButton(
                        text: "Sign Up",
                        onTap: () {
                          // First validate form fields
                          if (_formKey.currentState!.validate()) {
                            // Then check if a user type is selected
                            if (context.read<AuthCubit>().userType == null) {
                              // Show error message if no user type is selected
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Please select a user type'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            } else {
                              // All validations passed, proceed with signup
                              if (context.read<AuthCubit>().image == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Please select an image'),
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
                        height: ScreenSize.height / 20,
                      ),
                      SigninFromSignup(),
                      SizedBox(
                        height: ScreenSize.height / 20,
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
