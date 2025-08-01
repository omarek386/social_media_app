import 'package:flutter/material.dart';

import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/media_query.dart';
import '../../../../core/utils/utils.dart';

class NormalTextfield extends StatelessWidget {
  const NormalTextfield({
    super.key,
    required this.controller,
    required this.formKey,
    required this.hint,
    required this.label,
    required this.type,
    required this.theme,
    this.validator,
  });
  final TextEditingController controller;
  final GlobalKey<FormState> formKey;
  final String hint;
  final String label;
  final TextInputType type;
  final String? Function(String?)? validator;
  final ThemeClass theme;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              label,
              style: TextStyle(
                color: theme.inputTextColor,
                fontSize: context.screenWidth / 20,
                fontFamily: kBodyfont,
              ),
            ),
          ],
        ),
        SizedBox(
          height: context.screenHeight / 60,
        ),
        TextFormField(
          style: TextStyle(
            color: const Color(0xffBBE1FA),
            fontSize: context.screenWidth / 25,
            fontFamily: kBodyfont,
          ),
          cursorColor: theme.kPrimaryColor,
          keyboardType: type,
          controller: controller,
          decoration: InputDecoration(
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: theme.kPrimaryColor,
                width: context.screenWidth / 250,
              ),
              borderRadius: BorderRadius.circular(
                context.screenWidth / 40,
              ),
            ),
            focusColor: theme.kPrimaryColor,
            fillColor: theme.kThirdColor,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                context.screenWidth / 40,
              ),
            ),
            hintText: hint,
            hintStyle: TextStyle(
              color: const Color(0xffBBE1FA),
              fontSize: context.screenWidth / 25,
              fontFamily: kBodyfont,
            ),
          ),
          validator: validator,
        ),
      ],
    );
  }
}
