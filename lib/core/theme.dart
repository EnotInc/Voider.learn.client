import 'package:flutter/material.dart';

final defaulTheme = ThemeData(
  scaffoldBackgroundColor: const Color(0xFF2D2D2D),
  primaryColor: Color(0xFF06D001),
  textTheme: TextTheme(
    bodyMedium: TextStyle(color: Colors.white),
    displaySmall: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
    bodyLarge: TextStyle(color: Colors.white),
    displayLarge: TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.bold,
      fontFamily: 'monospace',
    ),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(Colors.transparent),
      fixedSize: WidgetStatePropertyAll(Size(64, 64)),
      elevation: WidgetStatePropertyAll(0),
      splashFactory: NoSplash.splashFactory,
      overlayColor: WidgetStateProperty.all(Colors.transparent),
    ),
  ),

  textButtonTheme: TextButtonThemeData(
    style: ButtonStyle(
      foregroundColor: WidgetStateProperty.all(Colors.white),
      splashFactory: NoSplash.splashFactory,
      overlayColor: WidgetStateProperty.all(Colors.transparent),
      textStyle: WidgetStatePropertyAll(TextStyle(fontWeight: FontWeight.w900)),
    ),
  ),

  inputDecorationTheme: InputDecorationTheme(
    focusedBorder: UnderlineInputBorder(
      borderSide: BorderSide(color: Colors.white),
    ),
    enabledBorder: UnderlineInputBorder(
      borderSide: BorderSide(color: Colors.blueGrey),
    ),
    activeIndicatorBorder: BorderSide(color: Colors.red),
    labelStyle: TextStyle(color: Colors.white),
    contentPadding: EdgeInsets.only(left: 16),
  ),

  dialogTheme: DialogThemeData(
    backgroundColor: Color(0xFF2D2D2D),
    actionsPadding: EdgeInsets.all(32),
    titleTextStyle: TextStyle(color: Colors.white),
  ),

  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    selectedItemColor: Colors.green,
    unselectedItemColor: Colors.white,
  ),
);
