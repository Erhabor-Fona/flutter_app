import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../helper/constant/colors_resource.dart';
import '../../helper/constant/dimensions_resource.dart';
import '../../helper/constant/images_resource.dart';
import '../../helper/theme/theme/text_styles.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? errorText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final bool? obscureText;
  final bool? enabled;
  final bool? readOnly;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Color? fillColor;
  final Color? hintColor;
  final int? maxLines;
  final int? minLines;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextStyle? errorStyle;
  final EdgeInsets? contentPadding;
  final FocusNode? focusNode;
  final AutovalidateMode? autoValidateMode;
  final InputBorder? errorBorder;
  final Function(String? value)? onChanged;
  final Function(String? value)? onFieldSubmitted;
  final String? Function(String? value)? validator;
  final InputBorder? border;
  final InputBorder? focusedErrorBorder;
  final InputBorder? disabledBorder;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;
  final Function()? onEditingComplete;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final Widget? prefix;
  final TextAlignVertical? textAlignVertical;
  final bool? isDense;
  final BoxConstraints? prefixIconConstraints;

  const CustomTextField({
    Key? key,
    this.readOnly,
    this.controller,
    this.hintText,
    this.keyboardType,
    this.inputFormatters,
    this.obscureText,
    this.enabled = true,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.prefixIconConstraints,
    this.prefix,
    this.onChanged,
    this.isDense,
    this.fillColor,
    this.maxLines,
    this.minLines,
    this.textStyle,
    this.textAlignVertical,
    this.hintStyle,
    this.errorStyle,
    this.hintColor,
    this.errorText,
    this.contentPadding,
    this.textInputAction,
    this.onFieldSubmitted,
    this.focusNode,
    this.autoValidateMode,
    this.errorBorder,
    this.border,
    this.focusedBorder,
    this.focusedErrorBorder,
    this.disabledBorder,
    this.borderRadius,
    this.enabledBorder,
    this.onTap,
    this.onEditingComplete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: onTap,
      controller: controller,
      textInputAction: textInputAction ?? TextInputAction.done,
      autovalidateMode: AutovalidateMode.disabled,
      inputFormatters: inputFormatters,
      enabled: enabled,
      focusNode: focusNode,
      maxLines: maxLines ?? 1,
      minLines: minLines ?? 1,
      keyboardType: keyboardType,
      obscureText: obscureText ?? false,
      style: textStyle ??
          textTheme.labelMedium?.copyWith(
            fontSize: Dim.D_14.sp,
            fontWeight: FontWeight.w500,
          ),
      textAlignVertical: textAlignVertical ?? TextAlignVertical.center,
      textAlign: TextAlign.left,
      onChanged: onChanged,
      validator: validator,
      readOnly: readOnly ?? false,
      decoration: InputDecoration(
        floatingLabelAlignment: FloatingLabelAlignment.center,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: contentPadding ??
            EdgeInsets.symmetric(
              horizontal: Dim.D_12.w,
              vertical: Dim.D_17.h,
            ),
        isDense: isDense ?? true,
        focusedBorder: focusedBorder ??
            OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  Dim.D_12,
                ),
                borderSide:
                    const BorderSide(color: ColorsResource.bluePrimaryColor)),
        enabledBorder: enabledBorder ??
            border ??
            OutlineInputBorder(
                borderRadius: BorderRadius.circular(Dim.RADIUS_SMALL),
                borderSide:
                    const BorderSide(color: ColorsResource.borderColor)),
        border: border ??
            OutlineInputBorder(
                borderRadius: BorderRadius.circular(Dim.RADIUS_SMALL),
                borderSide:
                    const BorderSide(color: ColorsResource.borderColor)),
        disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(Dim.RADIUS_SMALL),
            borderSide: const BorderSide(color: ColorsResource.borderColor)),
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(Dim.RADIUS_SMALL),
            borderSide: const BorderSide(color: ColorsResource.errorColor)),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(Dim.RADIUS_SMALL),
            borderSide: const BorderSide(color: ColorsResource.errorColor)),
        hintText: hintText,
        hintStyle: hintStyle ??
            textTheme.bodyMedium?.copyWith(
              color: hintColor ?? ColorsResource.hintColor,
              fontSize: Dim.D_15.sp,
              fontWeight: FontWeight.w400,
            ),
        errorStyle: errorStyle ??
            textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.error),
        errorText: errorText,
        prefixIcon: prefixIcon,
        prefix: prefix,
        prefixIconConstraints: prefixIconConstraints,
        suffixIcon: suffixIcon,
        fillColor: fillColor ?? ColorsResource.whiteColor,
        filled: true,
        errorMaxLines: 2,
      ),
      cursorColor: ColorsResource.bluePrimaryColor,
      cursorErrorColor: ColorsResource.errorColor,
      onFieldSubmitted: onFieldSubmitted,
      onEditingComplete: onEditingComplete,
    );
  }
}


class CustomTextFielded extends StatelessWidget {
  final TextEditingController? textEditingController;
  final EdgeInsets? contentPadding;
  final bool? icon;
  final String? hint, suffixIcon;
  final Function()? onClickSuffixIcon;
  final Function(String?)? onValueChanged;
  final String? Function(String?)? validator;
  final bool obscureText;
  final TextInputAction? textInputAction;
  final TextInputType? textInputType;
  final int? maxlength;
  final bool? isValid;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextStyle? errorStyle;
  final Color? hintColor;
  final InputBorder? border;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final bool? isDense;
  final String? errorText;
  final Widget? prefixIcon;
  final Widget? prefix;
  final Color? fillColor;
  final BoxConstraints? prefixIconConstraints;

  const CustomTextFielded({
    super.key,
    this.textEditingController,
    this.hint,
    this.suffixIcon,
    this.onClickSuffixIcon,
    this.obscureText = false,
    this.onValueChanged,
    this.validator,
    this.textInputAction,
    this.textInputType,
    this.maxlength,
    this.isValid,
    this.textStyle,
    this.errorStyle,
    this.hintStyle,
    this.hintColor,
    this.contentPadding,
    this.isDense,
    this.focusedBorder,
    this.enabledBorder,
    this.border,
    this.prefixIcon,
    this.prefix,
    this.prefixIconConstraints,
    this.errorText,
    this.fillColor,
    this.icon = true
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: textEditingController,
      onChanged: onValueChanged,
      validator: validator,
      maxLength: maxlength,
      buildCounter: (context, {required currentLength, required isFocused, maxLength}) {
        return SizedBox.shrink();
      },
      autovalidateMode: AutovalidateMode.disabled,
      textInputAction: textInputAction,
      keyboardType: textInputType,
      style: textStyle ?? textTheme.labelMedium?.copyWith(
        fontSize: Dim.D_14.sp,
            fontWeight: FontWeight.w500,
          ),
      obscureText: obscureText,
      cursorColor: ColorsResource.blackColor,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: hintStyle ?? textTheme.bodyMedium?.copyWith(
          color: hintColor ?? ColorsResource.hintColor,
              fontSize: Dim.D_15.sp,
              fontWeight: FontWeight.w400,
            ),
        errorStyle: isValid ?? false ? TextStyle(
          color: Colors.transparent,
          fontSize: 0,
        ) : textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: Theme.of(context).colorScheme.error),
        errorMaxLines: 2,
        suffixIcon: suffixIcon != null
            ? GestureDetector(
          onTap: onClickSuffixIcon,
          // child: SvgPicture.asset(
          //   suffixIcon ?? "",
          //   height: DimensionsResource.D_20,
          //   width: DimensionsResource.D_20,
          //   fit: BoxFit.scaleDown,
          // ),
          child: SvgPicture.asset(
            ImagesResource.EYE_ICON,
                  height: Dim.D_24.h,
                  width: Dim.D_24.w,
                  fit: BoxFit.scaleDown,
                  colorFilter: icon ?? true
                      ? null
                      : const ColorFilter.mode(
                          ColorsResource.bluePrimaryColor,
                          BlendMode.srcIn,
                        ),
                ),
        )

        : null,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dim.D_8),
          borderSide: BorderSide(color: ColorsResource.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dim.D_8),
          borderSide: BorderSide(color: ColorsResource.bluePrimaryColor),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dim.D_8),
          borderSide: BorderSide(
              color: isValid ?? false
                  ? ColorsResource.borderColor
                  : ColorsResource.errorColor),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dim.D_8),
          borderSide: BorderSide(color: ColorsResource.borderColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dim.D_8),
          borderSide: BorderSide(
              color: isValid ?? false
                  ? ColorsResource.bluePrimaryColor
                  : ColorsResource.errorColor),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Dim.D_8),
          borderSide: BorderSide(color: ColorsResource.borderColor),
        ),
      ),
    );
  }
}


// decoration: InputDecoration(
//   floatingLabelAlignment: FloatingLabelAlignment.center,
//   floatingLabelBehavior: FloatingLabelBehavior.always,
//   contentPadding: contentPadding ??
//       EdgeInsets.symmetric(
//         horizontal: DimensionsResource.D_12.w,
//         vertical: DimensionsResource.D_17.h,
//       ),
//   isDense: isDense ?? true,
//   focusedBorder: focusedBorder ??
//       OutlineInputBorder(
//           borderRadius: BorderRadius.circular(
//             DimensionsResource.D_12,
//           ),
//           borderSide:
//           const BorderSide(color: ColorsResource.PRIMARY_COLOR)),
//   enabledBorder: enabledBorder ??
//       border ??
//       OutlineInputBorder(
//           borderRadius:
//           BorderRadius.circular(DimensionsResource.RADIUS_SMALL),
//           borderSide:
//           const BorderSide(color: ColorsResource.BORDER_COLOR)),
//   border: border ??
//       OutlineInputBorder(
//           borderRadius:
//           BorderRadius.circular(DimensionsResource.RADIUS_SMALL),
//           borderSide:
//           const BorderSide(color: ColorsResource.BORDER_COLOR)),
//   disabledBorder: OutlineInputBorder(
//       borderRadius:
//       BorderRadius.circular(DimensionsResource.RADIUS_SMALL),
//       borderSide: const BorderSide(color: ColorsResource.BORDER_COLOR)),
//   errorBorder: OutlineInputBorder(
//       borderRadius:
//       BorderRadius.circular(DimensionsResource.RADIUS_SMALL),
//       borderSide: const BorderSide(color: ColorsResource.ERROR_COLOR)),
//   focusedErrorBorder: OutlineInputBorder(
//       borderRadius:
//       BorderRadius.circular(DimensionsResource.RADIUS_SMALL),
//       borderSide: const BorderSide(color: ColorsResource.ERROR_COLOR)),
//   hintText: hint,
//   hintStyle: hintStyle ??
//       textTheme.bodyMedium?.copyWith(
//         color: hintColor ?? ColorsResource.HINT_COLOR,
//         fontSize: DimensionsResource.D_15.sp,
//         fontWeight: FontWeight.w400,
//       ),
//   errorStyle: errorStyle ??
//       textTheme.bodyMedium?.copyWith(
//           fontWeight: FontWeight.w700,
//           color: Theme.of(context).colorScheme.error),
//   errorText: errorText,
//   prefixIcon: prefixIcon,
//   prefix: prefix,
//   prefixIconConstraints: prefixIconConstraints,
//   fillColor: fillColor ?? ColorsResource.COLOR_WHITE,
//   filled: true,
//   errorMaxLines: 2,
// ),