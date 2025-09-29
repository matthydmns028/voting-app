import 'package:flutter/material.dart';

class AppColors {
  static const lightBlue = Color(0xFF3EBAD0);
  static const darkGrey = Color(0xFF282728);
}

class TextStyles {
  static TextStyle heading = TextStyle(
    fontFamily: 'ubuntu',
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.darkGrey,
  );
  static TextStyle body = TextStyle(
    fontFamily: 'ubuntu',
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.darkGrey,
  );
}
