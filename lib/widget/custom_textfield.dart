import 'package:flutter/material.dart';
import 'package:voting/assets.dart';

class CustomTextfield extends StatelessWidget {
  const CustomTextfield({
    required this.controller, 
    required this.textInputType,
    required this.textInputAction,
    required this.hint,
    this.isObscure = false,
    super.key,
    });

  final TextEditingController controller;
  final TextInputType textInputType;
  final TextInputAction textInputAction;
  final String hint;
  final bool isObscure;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: TextStyles.body,
      keyboardType: textInputType,
      textInputAction: textInputAction,
      obscureText: isObscure,

      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: AppColors.darkGrey, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: AppColors.darkGrey, width: 1),
        ),
        hintText: hint,
      ),
    );
  }
}
