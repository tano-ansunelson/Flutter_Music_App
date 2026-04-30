import 'package:client/core/theme/app_pallate.dart';
import 'package:flutter/material.dart';

class Apptheme {
  static OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderSide: BorderSide(color: color, width: 3),
    borderRadius: BorderRadius.circular(10),
  );

  static final darkThemeMode = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: AppPallate.backgroundColor,
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: EdgeInsets.all(20),
      enabledBorder: _border(AppPallate.borderColor),
      focusedBorder: _border(AppPallate.gradient2),
    ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppPallate.backgroundColor,
      //selectedItemColor: AppPallate.gradient2,
      //unselectedItemColor: AppPallate.borderColor,
    ),
  );
}
