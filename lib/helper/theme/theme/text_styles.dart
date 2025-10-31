import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../constant/colors_resource.dart';
import '../../constant/constants_resource.dart';
import '../../constant/dimensions_resource.dart';

TextTheme textTheme = TextTheme(
  displayLarge: TextStyle(
    fontFamily: ConstantsResource.SF_PRO_FONT,
    fontSize: Dim.FONT_SIZE_4X_EXTRA_LARGE.sp, // 34
    fontWeight: FontWeight.w700,
    color: ColorsResource.textColor,
  ),
  displayMedium: TextStyle(
    fontFamily: ConstantsResource.SF_PRO_FONT,
    fontSize: Dim.FONT_SIZE_3X_EXTRA_LARGE.sp, // 32
    fontWeight: FontWeight.w500,
    color: ColorsResource.textColor,
  ),
  displaySmall: TextStyle(
    fontFamily: ConstantsResource.SF_PRO_FONT,
    fontSize: Dim.FONT_SIZE_2X_EXTRA_LARGE.sp, // 30
    fontWeight: FontWeight.w300,
    color: ColorsResource.textColor,
  ),
  headlineLarge: TextStyle(
    fontFamily: ConstantsResource.SF_PRO_FONT,
    fontSize: Dim.FONT_SIZE_1X_EXTRA_LARGE.sp, // 28
    fontWeight: FontWeight.w700,
    color: ColorsResource.textColor,
  ),
  headlineMedium: TextStyle(
    fontFamily: ConstantsResource.SF_PRO_FONT,
    fontSize: Dim.FONT_SIZE_LARGE.sp, // 26
    fontWeight: FontWeight.w500,
    color: ColorsResource.textColor,
  ),
  headlineSmall: TextStyle(
    fontFamily: ConstantsResource.SF_PRO_FONT,
    fontSize: Dim.FONT_SIZE_4X_EXTRA_MEDIUM.sp, // 24
    fontWeight: FontWeight.w300,
    color: ColorsResource.textColor,
  ),
  titleLarge: TextStyle(
    fontFamily: ConstantsResource.SF_PRO_FONT,
    fontSize: Dim.FONT_SIZE_3X_EXTRA_MEDIUM.sp, // 22
    fontWeight: FontWeight.w700,
    color: ColorsResource.textColor,
  ),
  titleMedium: TextStyle(
    fontFamily: ConstantsResource.SF_PRO_FONT,
    fontSize: Dim.FONT_SIZE_2X_EXTRA_MEDIUM.sp, // 20
    fontWeight: FontWeight.w500,
    color: ColorsResource.textColor,
  ),
  titleSmall: TextStyle(
    fontFamily: ConstantsResource.SF_PRO_FONT,
    fontSize: Dim.FONT_SIZE_1X_EXTRA_MEDIUM.sp, // 18
    fontWeight: FontWeight.w300,
    color: ColorsResource.textColor,
  ),
  labelLarge: TextStyle(
    fontFamily: ConstantsResource.SF_PRO_FONT,
    fontSize: Dim.FONT_SIZE_MEDIUM.sp, // 16
    fontWeight: FontWeight.w700,
    color: ColorsResource.textColor,
  ),
  labelMedium: TextStyle(
    fontFamily: ConstantsResource.SF_PRO_FONT,
    fontSize: Dim.FONT_SIZE_SMALL.sp, // 14
    fontWeight: FontWeight.w500,
    color: ColorsResource.textColor,
  ),
  labelSmall: TextStyle(
    fontFamily: ConstantsResource.SF_PRO_FONT,
    fontSize: Dim.FONT_SIZE_1X_EXTRA_SMALL.sp, // 12
    fontWeight: FontWeight.w300,
    color: ColorsResource.textColor,
  ),
  bodyLarge: TextStyle(
    fontFamily: ConstantsResource.SF_PRO_FONT,
    fontSize: Dim.FONT_SIZE_2X_EXTRA_SMALL.sp, // 11
    fontWeight: FontWeight.w700,
    color: ColorsResource.textColor,
  ),
  bodyMedium: TextStyle(
    fontFamily: ConstantsResource.SF_PRO_FONT,
    fontSize: Dim.FONT_SIZE_3X_EXTRA_SMALL.sp, // 10
    fontWeight: FontWeight.w500,
    color: ColorsResource.textColor,
  ),
  bodySmall: TextStyle(
    fontFamily: ConstantsResource.SF_PRO_FONT,
    fontSize: Dim.FONT_SIZE_4X_EXTRA_SMALL.sp, // 8
    fontWeight: FontWeight.w300,
    color: ColorsResource.textColor,
  ),
);
