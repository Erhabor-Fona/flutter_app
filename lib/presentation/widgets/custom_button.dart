
import 'package:dotted_border/dotted_border.dart';
import 'package:drivelink/presentation/widgets/progress_indicator_widget.dart';
import 'package:drivelink/presentation/widgets/text_view_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../helper/constant/colors_resource.dart';
import '../../helper/constant/dimensions_resource.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final Color? titleColor;
  final TextStyle? titleStyle;
  final double? height, width;
  final Color bgColor;
  final Color borderColor;
  final String? prefixIcon;
  final Color prefixIconColor;
  final double? prefixIconHeight, prefixIconWidth;
  final BoxFit? prefixIconFit;
  final Function() onTap;
  final bool isDashedBorder;
  final bool isLoading;
  final Color loadingColor;
  final isDisabled;



  const CustomButton({
    super.key,
    required this.title,
    this.titleColor,
    this.titleStyle,
    this.height,
    this.width,
    this.bgColor = ColorsResource.bluePrimaryColor,
    this.borderColor = ColorsResource.bluePrimaryColor,
    this.prefixIcon,
    this.prefixIconColor = ColorsResource.whiteColor,
    this.prefixIconHeight,
    this.prefixIconWidth,
    this.prefixIconFit,
    required this.onTap,
    this.isDashedBorder = false,
    this.isLoading = false,
    required this.loadingColor,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (isLoading == false && isDisabled == false) {
          if (FocusScope.of(context).hasFocus) {
            FocusScope.of(context).unfocus();
          }

          if (FocusManager.instance.primaryFocus?.hasFocus ?? false) {
            FocusManager.instance.primaryFocus?.unfocus();
          }
          onTap();
        }
      },
      child: DottedBorder(
        color: isDashedBorder ? borderColor : Colors.transparent,
        padding: EdgeInsets.zero,
        dashPattern: const [4, 0, 4],
        strokeWidth: Dim.D_3,
        borderType: BorderType.RRect,
        radius: const Radius.circular(Dim.D_8),
        child: Container(
          height: height ?? Dim.D_48.h,
          width: width ?? Dim.D_335.w,
          decoration: BoxDecoration(
            color: isDisabled ? ColorsResource.shimmerBaseColor : bgColor,
            borderRadius: BorderRadius.circular(Dim.D_8),
            border: isDashedBorder
                ? null
                : Border.all(
                    color: isDisabled
                        ? ColorsResource.shimmerBaseColor
                        : borderColor),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isLoading) ...[
                CustomProgressIndicatorWidget(
                  color: loadingColor,
                  margin: EdgeInsets.zero,
                  radius: Dim.D_20,
                ),
                SizedBox(width: Dim.D_12.w),
              ],
              if (prefixIcon != null) ...[
                SvgPicture.asset(
                  prefixIcon ?? '',
                  height: prefixIconHeight,
                  width: prefixIconWidth,
                  fit: prefixIconFit ?? BoxFit.contain,
                  colorFilter: ColorFilter.mode(
                    prefixIconColor,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: Dim.D_12.w),
              ],
              TextViewWidget(
                text: title,
                textStyle: titleStyle ??
                    Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: titleColor ?? ColorsResource.whiteColor,
                          fontWeight: FontWeight.w600,
                        ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
