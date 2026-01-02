
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'colors.dart';

var appLightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  primaryColor: appWhite,
  indicatorColor: appBlack,
  cardColor: appWhite,
  canvasColor: appWhite,
  primaryColorDark: appBlack,
  primaryColorLight: appGrayBackground,
  hintColor: appGray,
  textSelectionTheme: const TextSelectionThemeData(
    cursorColor: appBlack,
  ),
  primaryTextTheme: TextTheme(
    displaySmall: GoogleFonts.openSans(
        color: appBlack, fontSize: 10, fontWeight: FontWeight.w400),
    displayMedium: GoogleFonts.openSans(
        color: appBlack, fontSize: 12, fontWeight: FontWeight.w600),
    displayLarge: GoogleFonts.openSans(
        color: appBlack, fontSize: 16, fontWeight: FontWeight.w600),
    headlineLarge: GoogleFonts.openSans(
        color: appBlack, fontSize: 24, fontWeight: FontWeight.w700),
    headlineMedium: GoogleFonts.openSans(
        color: appBlack, fontSize: 16, fontWeight: FontWeight.w600),
    headlineSmall: GoogleFonts.openSans(
        color: appBlack, fontSize: 12, fontWeight: FontWeight.w400),
    bodyLarge: GoogleFonts.openSans(
        color: appBlack, fontSize: 24, fontWeight: FontWeight.w600),
    bodyMedium: GoogleFonts.openSans(
        color: appBlack, fontSize: 20, fontWeight: FontWeight.w500),
    bodySmall: GoogleFonts.openSans(
        color: appBlack, fontSize: 16, fontWeight: FontWeight.w400),
  ),
  buttonTheme: const ButtonThemeData(
      textTheme: ButtonTextTheme.primary,
      buttonColor: appGray,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8))),
      disabledColor: appGray),
);

var appDarkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  primaryColor: appBlack,
  canvasColor: appWhite,
  indicatorColor: appWhite,
  cardColor: appGrayDark,
  primaryColorDark: appGrayDark,
  primaryColorLight: appGrayDark,
  hintColor: appGray,
  textSelectionTheme: const TextSelectionThemeData(
    cursorColor: appWhite,
  ),
  primaryTextTheme: TextTheme(
    displaySmall: GoogleFonts.openSans(
        color: appWhite, fontSize: 10, fontWeight: FontWeight.w400),
    displayMedium: GoogleFonts.openSans(
        color: appWhite, fontSize: 12, fontWeight: FontWeight.w600),
    displayLarge: GoogleFonts.openSans(
        color: appWhite, fontSize: 16, fontWeight: FontWeight.w600),
    headlineLarge: GoogleFonts.openSans(
        color: appWhite, fontSize: 24, fontWeight: FontWeight.w700),
    headlineMedium: GoogleFonts.openSans(
        color: appWhite, fontSize: 18, fontWeight: FontWeight.w600),
    headlineSmall: GoogleFonts.openSans(
        color: appWhite, fontSize: 15, fontWeight: FontWeight.w400),
    bodyLarge: GoogleFonts.openSans(
        color: appWhite, fontSize: 24, fontWeight: FontWeight.w600),
    bodyMedium: GoogleFonts.openSans(
        color: appWhite, fontSize: 20, fontWeight: FontWeight.w500),
    bodySmall: GoogleFonts.openSans(
        color: appWhite, fontSize: 16, fontWeight: FontWeight.w400),
  ),
  buttonTheme: const ButtonThemeData(
    textTheme: ButtonTextTheme.primary,
    buttonColor: appGray,
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(8))),
    disabledColor: appGray,
  ),
);