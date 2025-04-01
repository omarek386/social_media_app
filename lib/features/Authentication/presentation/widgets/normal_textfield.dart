import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/utils.dart';

class NormalTextfield extends StatelessWidget {
  const NormalTextfield({
    super.key,
    required this.controller,
    required this.formKey,
    required this.hint,
    required this.label,
    required this.type,
    this.validator,
  });
  final TextEditingController controller;
  final GlobalKey<FormState> formKey;
  final String hint;
  final String label;
  final TextInputType type;
  final String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              label,
              style: TextStyle(
                color: kPrimaryColor,
                fontSize: ScreenUtil.defaultSize.width / 20,
                fontFamily: kBodyfont,
              ),
            ),
          ],
        ),
        SizedBox(
          height: ScreenUtil.defaultSize.height / 60,
        ),
        TextFormField(
          cursorColor: kPrimaryColor,
          style: const TextStyle(
            color: Colors.white,
          ),
          keyboardType: type,
          controller: controller,
          decoration: InputDecoration(
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: kPrimaryColor,
                width: ScreenUtil.defaultSize.width / 250,
              ),
              borderRadius: BorderRadius.circular(
                ScreenUtil.defaultSize.width / 40,
              ),
            ),
            focusColor: kPrimaryColor,
            fillColor: kThirdColor,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                ScreenUtil.defaultSize.width / 40,
              ),
            ),
            hintText: hint,
            hintStyle: TextStyle(
              color: kBGColor,
              fontSize: ScreenUtil.defaultSize.width / 25,
              fontFamily: kBodyfont,
            ),
          ),
          validator: validator,
        ),
      ],
    );
  }
}
