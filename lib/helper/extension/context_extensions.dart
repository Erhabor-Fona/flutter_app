import 'package:flutter/material.dart';

import '../constant/colors_resource.dart';
import '../constant/constants_resource.dart';

extension ContextExtensions on BuildContext {
  void showSuccessSnackBar(String msg) {
    final snackBar = SnackBar(
        duration: const Duration(seconds: ConstantsResource.SNACKBAR_DURATION),
        content: Text(msg),
        backgroundColor: ColorsResource.bluePrimaryColor);
    ScaffoldMessenger.of(this).showSnackBar(snackBar);
  }

  void showErrorSnackBar(String msg) {
    final snackBar = SnackBar(
        duration: const Duration(seconds: ConstantsResource.SNACKBAR_DURATION),
        content: Text(msg),
        backgroundColor: ColorsResource.errorColor);
    ScaffoldMessenger.of(this).showSnackBar(snackBar);
  }
}
