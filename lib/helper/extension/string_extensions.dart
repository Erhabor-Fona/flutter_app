import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../constant/strings_resource.dart' show StringsResource;

extension StringExtensions on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }

  dynamic get validateEmail {
    if (length == 0) {
      return StringsResource.EMAIL_REQUIRED;
    } else if (!RegExp(
            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
        .hasMatch(this)) {
      return StringsResource.STR_INVALID_EMAIL;
    } else {
      return null;
    }
  }

  dynamic get validateOtp {
    if (length == 0) {
      return StringsResource.OTP_REQUIRED;
    } else if (length < 6) {
      return StringsResource.INCOMPLETE_OTP;
    } else {
      return null;
    }
  }
   isValidOtp(String otp, String errorMessage) {
     if (otp.length == 0) {
       return errorMessage;
     } else if (otp.length < 6) {
       return errorMessage;
     } else {
       return null;
     }
  }

  // dynamic get validatePassword {
  //   if (length == 0) {
  //     return StringsResource.STR_ENTER_PASSWORD;
  //   } else if (!isValidPassword(this)) {
  //     return StringsResource.STR_INVALID_PASSWORD;
  //   }
  //   return null;
  // }
  String? validatePasswords(String password) {
    if (password.isEmpty) {
      return StringsResource.STR_ENTER_PASSWORD;
    }
    if (password.length < 8) {
      return 'Password must be at least 8 characters long.';
    }
    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      return 'Password must contain at least one uppercase letter.';
    }
    if (!RegExp(r'[a-z]').hasMatch(password)) {
      return 'Password must contain at least one lowercase letter.';
    }
    if (!RegExp(r'\d').hasMatch(password)) {
      return 'Password must contain at least one digit.';
    }
    if (!RegExp(r'[_\W]').hasMatch(password)) {
      return 'Password must contain at least one special character.';
    }

    // If all checks are passed, return null (indicating no error)
    return null;
  }
  dynamic get validateTime {
    if (length == 0) {
      return StringsResource.STR_ENTER_TIME;
    }
    return null;
  }
  dynamic get validateLocation {
    if (length == 0) {
      return StringsResource.STR_ENTER_LOCATION;
    }
    return null;
  }
   validateConfromPassword(String oldPass, String newPass) {
    // if (length == 0) {
    //   return StringsResource.STR_ENTER_PASSWORD;
    // } else if (!isValidPassword(this)) {
    //   return StringsResource.STR_INVALID_PASSWORD;
    // } else
      if (oldPass != newPass) {
      return StringsResource.PASSWORD_NOT_MATCHED;
    }
    return null;
  }

  bool isValidPassword(String password) {
    RegExp regex = RegExp(r"^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[_\W]).{8,}$");
    // RegExp regex = RegExp(r"^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$");
    return regex.hasMatch(password);
  }

  dynamic get validateName {
    if (length == 0) {
      return StringsResource.STR_EMPTY_NAME;
    } else if (!RegExp(r"^[a-zA-Z]{1,}(?:[ ]?[a-zA-Z]+)*$").hasMatch(this)) {
      return StringsResource.STR_INVALID_NAME;
    } else {
      return null;
    }
  }

  dynamic validateConfirmPassword(String password) {
    if (length == 0) {
      return StringsResource.STR_ENTER_PASSWORD;
    } else if (!isValidPassword(this)) {
      return StringsResource.STR_INVALID_PASSWORD;
    } else if (this != password) {
      return StringsResource.STR_PASSWORD_MISMATCH;
    } else {
      return null;
    }
  }

  dynamic checkCardNumberValidity() {
    if (isEmpty) {
      return StringsResource.ENTER_CARD_NUMBER;
    }

    if (RegExp(
            r'^(?:4[0-9]{12}(?:[0-9]{3})?|[25][1-7][0-9]{14}|6(?:011|5[0-9][0-9])[0-9]{12}|3[47][0-9]{13}|3(?:0[0-5]|[68][0-9])[0-9]{11,13}|(?:2131|1800|35\d{3})\d{11}|(62[0-9]{14,17}))$')
        .hasMatch(this)) {
      return null;
    } else {
      return StringsResource.INVALID_CARD_NUMBER;
    }
  }

  dynamic checkCvvValidity() {
    if (length == 0) {
      return StringsResource.ENTER_CVV;
    } else if (length == 3 || length == 4) {
      return null;
    } else {
      return StringsResource.INVALID_CVV;
    }
  }

  String formatDate(String inFormat, String outFormat) {
    DateTime parseDate = DateFormat(inFormat).parse(this);
    var inputDate = DateTime.parse(parseDate.toString());
    var outputFormat = DateFormat(outFormat);
    return outputFormat.format(inputDate);
  }

  String convertStringToBase64() {
    Codec<String, String> stringToBase64 = utf8.fuse(base64);
    return stringToBase64.encode(this);
  }

  Color hexToColor() {
    return Color(int.parse(replaceFirst('#', '0xFF')));
  }

  String get removeSpaces {
    List<String> list = split(' ');
    return list.join();
  }
}
