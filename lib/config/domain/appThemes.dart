


import 'package:flutter/material.dart';
import 'package:pasman/config/domain/appcolors.dart';

class AppThemes {

  static final ThemeData lightThemeData  = ThemeData(
    scaffoldBackgroundColor: AppColors.scaffoldlightmode,
    brightness: Brightness.light,
    textTheme: TextTheme(
      bodySmall: TextStyle(color: AppColors.textlightmode),
      bodyMedium: TextStyle(color: AppColors.textlightmode),
      bodyLarge: TextStyle(color: AppColors.textlightmode)
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.buttonlightmode,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
      )
    ),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: AppColors.scaffoldlightmode,
      titleTextStyle: TextStyle(color: AppColors.textlightmode,fontFamily: "bold",fontSize: 20)
    )
  );
  static final ThemeData darkThemeData = ThemeData(
      scaffoldBackgroundColor: AppColors.scaffolddarkmode,
      brightness: Brightness.dark,
      textTheme: TextTheme(
          bodySmall: TextStyle(color: AppColors.textdarkmode),
          bodyMedium: TextStyle(color: AppColors.textdarkmode),
          bodyLarge: TextStyle(color: AppColors.textdarkmode)
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.buttondarkmode,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
          )
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
          backgroundColor: AppColors.scaffolddarkmode,
          titleTextStyle: TextStyle(color: AppColors.textdarkmode,fontFamily: "bold",fontSize: 20)
      )
  );
}