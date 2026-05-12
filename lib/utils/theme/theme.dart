import 'package:flutter/material.dart';
import 'package:mad_project/utils/theme/custom_theme/appbar_theme.dart';
import 'package:mad_project/utils/theme/custom_theme/bottomShade_theme.dart';
import 'package:mad_project/utils/theme/custom_theme/checkbox_theme.dart';
import 'package:mad_project/utils/theme/custom_theme/chip_theme.dart';
import 'package:mad_project/utils/theme/custom_theme/elevatedbutton_theme.dart';
import 'package:mad_project/utils/theme/custom_theme/outlined_button_theme.dart';
import 'package:mad_project/utils/theme/custom_theme/text_feild_theme.dart';
import 'package:mad_project/utils/theme/custom_theme/text_theme.dart';


class TAppTheme{
  TAppTheme._();


  ///Light Theme
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor:  Colors.white,
    textTheme: TTextTheme.lightTextTheme,
    chipTheme: TChipTheme.lightTChipTheme,
    appBarTheme: TAppbarTheme.lightAppBarTheme,
    checkboxTheme: TCheckboxTheme.lightCheckboxTheme,
    bottomSheetTheme: TBottomSheetTheme.lightBottomSheetTheme,
    elevatedButtonTheme: TElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: TOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: TTextFormFeildTheme.lightInputDecorationTheme,
  );
  ///Dark Theme
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.dark,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor:  Colors.black,
    textTheme: TTextTheme.darkTextTheme,
    chipTheme: TChipTheme.darkTChipTheme,
    appBarTheme: TAppbarTheme.darkAppBarTheme,
    checkboxTheme: TCheckboxTheme.darkcheckboxTheme,
    bottomSheetTheme: TBottomSheetTheme.darkBottomSheetTheme,
    elevatedButtonTheme: TElevatedButtonTheme.darkElevatedButtonTheme,
    outlinedButtonTheme: TOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: TTextFormFeildTheme.darkInputDecorationTheme,
  );
}