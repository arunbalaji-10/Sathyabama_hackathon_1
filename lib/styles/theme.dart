import 'package:flutter/material.dart';
import 'constants.dart';

final ThemeData appTheme = ThemeData(
  primaryColor: kPrimaryColor,
  colorScheme: ColorScheme.fromSwatch().copyWith(secondary: kAccentColor),
  scaffoldBackgroundColor: Colors.white,
  cardTheme: CardThemeData( // Changed from CardTheme to CardThemeData
    elevation: kCardElevation,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
  ),
  textTheme: TextTheme(
    titleLarge: TextStyle(fontWeight: FontWeight.bold, color: kPrimaryColor),
    titleMedium: TextStyle(color: Colors.black87), // Changed from subtitle1 to titleMedium
    bodyMedium: TextStyle(color: Colors.black),
  ),
  buttonTheme: ButtonThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    buttonColor: kPrimaryColor,
    textTheme: ButtonTextTheme.primary,
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: kPrimaryColor, // Changed from color to backgroundColor
    elevation: 1,
    iconTheme: IconThemeData(color: Colors.white),
    titleTextStyle: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w500), // Added for title styling
  ),
);