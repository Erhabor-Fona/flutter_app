import 'package:flutter/material.dart';
import '../../main.dart';
import '../../presentation/widgets/custom_button.dart';
import '../../presentation/widgets/text_view_widget.dart';
import '../constant/colors_resource.dart';
import '../constant/dimensions_resource.dart';
import '../constant/strings_resource.dart';
import '../flavours/flavor_config.dart';

class DialogUtils {
  static Future<bool?> showNoInternetDialog(
      {required BuildContext context,
      Function()? onRetry,
      bool hideRetry = false}) async {
    return await showDialog<bool>(
      barrierDismissible: false,
      context: context,
      useRootNavigator: false,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: Dim.D_15,
            vertical: Dim.D_20,
          ),
          backgroundColor: ColorsResource.whiteColor,
          titlePadding: const EdgeInsets.only(
            left: Dim.D_20,
            right: Dim.D_20,
            top: Dim.D_20,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Dim.D_12),
          ),
          title: Center(
            child: Text(
              StringsResource.STR_NO_INTERNET,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: ColorsResource.bluePrimaryColor,
                  fontWeight: FontWeight.w700),
            ),
          ),
          content: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  StringsResource.STR_CHECK_YOUR_INTERNET,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: ColorsResource.blackColor,
                      fontWeight: FontWeight.w400),
                ),
                const SizedBox(
                  height: Dim.D_25,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomButton(
                        loadingColor: ColorsResource.whiteColor,
                        title: StringsResource.STR_CLOSE,
                        bgColor: Colors.transparent,
                        titleColor: ColorsResource.bluePrimaryColor,
                        onTap: () {
                          Navigator.of(context).pop(true);
                        },
                      ),
                    ),
                    if (!hideRetry)
                      const SizedBox(
                        width: Dim.D_15,
                      ),
                    if (!hideRetry)
                      Expanded(
                        child: CustomButton(
                          loadingColor: ColorsResource.whiteColor,
                          title: StringsResource.STR_RETRY,
                          bgColor: ColorsResource.bluePrimaryColor,
                          borderColor: ColorsResource.bluePrimaryColor,
                          onTap: () {
                            Navigator.pop(globalNavigator.currentContext!);
                            onRetry!();
                          },
                        ),
                      ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  static Future<bool?> showAlertDialog(
      {required BuildContext context,
      required dynamic title,
      required String message}) async {
    return await showDialog<bool>(
      barrierDismissible: false,
      context: context,
      useRootNavigator: false,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: const EdgeInsets.symmetric(
              horizontal: Dim.D_15, vertical: Dim.D_20),
          backgroundColor: ColorsResource.whiteColor,
          titlePadding: const EdgeInsets.only(
              left: Dim.D_20, right: Dim.D_20, top: Dim.D_20),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Dim.D_12)),
          title: Center(
            child: Text(
              FlavorConfig.instance?.flavor == Flavor.staging
                  ? title.toString()
                  : StringsResource.STR_ALERT,
              textScaler: const TextScaler.linear(Dim.D_1),
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: ColorsResource.bluePrimaryColor,
                  fontWeight: FontWeight.w700),
            ),
          ),
          content: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextViewWidget(
                    textScaleFactor: true,
                    text: message,
                    textStyle: Theme.of(context)
                        .textTheme
                        .labelSmall
                        ?.copyWith(color: ColorsResource.blackColor)),
                const SizedBox(
                  height: Dim.D_25,
                ),
                CustomButton(
                  loadingColor: ColorsResource.whiteColor,
                  title: StringsResource.STR_CLOSE,
                  bgColor: Colors.transparent,
                  titleColor: ColorsResource.bluePrimaryColor,
                  onTap: () {
                    Navigator.of(context).pop(true);
                  },
                )
              ],
            ),
          ),
        );
      },
    );
  }

  static Future<bool?> showMicrosoftAlert(
      {required BuildContext context,
        required dynamic title,
        required Function() onTap,
        required String message}) async {
    return await showDialog<bool>(
      barrierDismissible: false,
      context: context,
      useRootNavigator: false,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: const EdgeInsets.symmetric(
              horizontal: Dim.D_15, vertical: Dim.D_20),
          backgroundColor: ColorsResource.whiteColor,
          titlePadding: const EdgeInsets.only(
              left: Dim.D_20, right: Dim.D_20, top: Dim.D_20),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Dim.D_12)),
          title: Center(
            child: Text(
              FlavorConfig.instance?.flavor == Flavor.staging
                  ? title.toString()
                  : StringsResource.STR_ALERT,
              textScaler: const TextScaler.linear(Dim.D_1),
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: ColorsResource.bluePrimaryColor,
                  fontWeight: FontWeight.w700),
            ),
          ),
          content: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextViewWidget(
                    textScaleFactor: true,
                    text: message,
                    textStyle: Theme.of(context)
                        .textTheme
                        .labelSmall
                        ?.copyWith(color: ColorsResource.blackColor)),
                const SizedBox(
                  height: Dim.D_25,
                ),
                CustomButton(
                  loadingColor: ColorsResource.whiteColor,
                  title: StringsResource.AUTHENTICATE,
                  bgColor: Colors.transparent,
                  titleColor: ColorsResource.bluePrimaryColor,
                  onTap: onTap
                )
              ],
            ),
          ),
        );
      },
    );
  }

  static Future<bool?> showDialogOKCallBack(
      {required BuildContext context,
      required String title,
      required String message,
      String? action,
      bool error = false,
      String? btnText}) async {
    return await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          contentPadding: const EdgeInsets.symmetric(
              horizontal: Dim.D_15, vertical: Dim.D_20),
          backgroundColor: ColorsResource.whiteColor,
          titlePadding: const EdgeInsets.only(
              left: Dim.D_20, right: Dim.D_20, top: Dim.D_20),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Dim.D_12)),
          title: TextViewWidget(
            textScaleFactor: true,
            align: TextAlign.center,
            text: title,
            textStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: ColorsResource.bluePrimaryColor,
                fontWeight: FontWeight.w700),
          ),
          content: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextViewWidget(
                    textScaleFactor: true,
                    text: message,
                    textStyle: Theme.of(context).textTheme.labelMedium),
                const SizedBox(
                  height: Dim.D_10,
                ),
                if (action != null)
                  TextViewWidget(
                      textScaleFactor: true,
                      align: TextAlign.start,
                      text: action,
                      textStyle: Theme.of(context).textTheme.labelMedium),
                const SizedBox(height: Dim.D_25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomButton(
                        loadingColor: ColorsResource.whiteColor,
                        title: StringsResource.STR_CLOSE,
                        bgColor: Colors.transparent,
                        titleColor: ColorsResource.bluePrimaryColor,
                        onTap: () {
                          Navigator.of(context).pop(false);
                        },
                      ),
                    ),
                    if (btnText != null)
                      const SizedBox(
                        width: Dim.D_15,
                      ),
                    if (btnText != null)
                      Expanded(
                        child: CustomButton(
                          loadingColor: ColorsResource.whiteColor,
                          title: btnText,
                          bgColor: ColorsResource.bluePrimaryColor,
                          borderColor: ColorsResource.bluePrimaryColor,
                          onTap: () {
                            Navigator.of(context).pop(true);
                          },
                        ),
                      ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
