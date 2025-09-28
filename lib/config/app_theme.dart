import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
    primaryColor: Colors.white,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
    scaffoldBackgroundColor: Colors.white, // nền toàn app
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: "Nunito_bold",


    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white, // AppBar trắng
      foregroundColor: Colors.black, // icon/text AppBar đen
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.white, // status bar trắng
        statusBarIconBrightness: Brightness.dark, // icon status bar đen
        systemNavigationBarColor: Colors.white, // thanh điều hướng trắng
        systemNavigationBarIconBrightness: Brightness.dark, // icon nav đen
      ),
    ),

    textTheme: const TextTheme(
      bodyMedium: TextStyle(
        fontSize: 16,
        color: AppColors.textPrimary,
      ),
    ),

    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.black, width: 2),
      ),
    ),
  );
}
