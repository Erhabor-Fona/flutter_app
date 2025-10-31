import 'package:drivelink/helper/theme/theme/text_styles.dart';
import 'package:flutter/material.dart';
import '../../constant/colors_resource.dart';
import '../../constant/constants_resource.dart';
import '../../constant/dimensions_resource.dart';


class AppTheme {
  static ThemeData themeData = ThemeData(
    useMaterial3: false,
    fontFamily: ConstantsResource.SF_PRO_FONT,
    brightness: Brightness.light,
    cardColor: ColorsResource.cardBackgroundColor,
    primaryColorDark: ColorsResource.bluePrimaryColor,
    scaffoldBackgroundColor: ColorsResource.whiteColor,
    primaryColor: ColorsResource.bluePrimaryColor,
    colorScheme: ThemeData()
        .colorScheme
        .copyWith(primary: ColorsResource.cardBackgroundColor),
    appBarTheme: const AppBarTheme(
        backgroundColor: ColorsResource.whiteColor,
        titleTextStyle: TextStyle(
            fontSize: Dim.D_20,
            fontWeight: FontWeight.normal,
            color: ColorsResource.blackColor)),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: ColorsResource.bluePrimaryColor,
      selectionColor: ColorsResource.borderColor,
      selectionHandleColor: ColorsResource.bluePrimaryColor,
    ),
    textTheme: textTheme,
  );
}
