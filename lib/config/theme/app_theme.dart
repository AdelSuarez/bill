import 'package:bill/config/theme/constants.dart';
import 'package:flutter/material.dart';

class AppTheme {
  ThemeData getTheme() => ThemeData(
    colorSchemeSeed: AppColor.primary.value,
    scaffoldBackgroundColor: AppColor.background.value,

    appBarTheme: AppBarTheme(
      scrolledUnderElevation: 0,
      backgroundColor: AppColor.background.value,
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      elevation: 3,
      backgroundColor: AppColor.primary.value,
    ),

    navigationBarTheme: NavigationBarThemeData(),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      // isDense: true,
      // fillColor: const Color.fromRGBO(238, 238, 238, 0.5),
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    ),
  );
}
