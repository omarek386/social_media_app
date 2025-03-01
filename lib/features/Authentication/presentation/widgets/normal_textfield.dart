import '../../../../core/utils/utils.dart';
import 'package:flutter/material.dart';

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
                fontSize: ScreenSize.width / 20,
                fontFamily: kBodyfont,
              ),
            ),
          ],
        ),
        SizedBox(
          height: ScreenSize.height / 60,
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
                width: ScreenSize.width / 250,
              ),
              borderRadius: BorderRadius.circular(
                ScreenSize.width / 40,
              ),
            ),
            focusColor: kPrimaryColor,
            fillColor: kThirdColor,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                ScreenSize.width / 40,
              ),
            ),
            hintText: hint,
            hintStyle: TextStyle(
              color: kBGColor,
              fontSize: ScreenSize.width / 25,
              fontFamily: kBodyfont,
            ),
          ),
          validator: validator,
        ),
      ],
    );
  }
}
