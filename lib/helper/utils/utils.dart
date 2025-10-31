import 'dart:convert';
import 'dart:developer';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import '../constant/colors_resource.dart';
import '../constant/common_keys.dart';
import '../constant/images_resource.dart';
import '../constant/strings_resource.dart';
import 'hive_utils.dart';

class Utils {
  static void console(String message) {
    if (kDebugMode) {
      log(message);
    }
  }

  static String convertSeconds(String secondsString) {
    if (secondsString.isEmpty) {
      return StringsResource.NA;
    }

    // Remove the 's' and parse to integer
    int seconds = int.tryParse(secondsString.replaceAll('s', '')) ?? 0;

    if (seconds < 60) {
      return "$seconds s"; // Less than 60 seconds
    } else if (seconds < 3600) {
      // Less than 1 hour, return minutes only
      int minutes = seconds ~/ 60;
      return minutes > 1 ? "$minutes mins" : "$minutes min";
    } else {
      // More than 1 hour, return hours and minutes
      int hours = seconds ~/ 3600;
      int minutes = (seconds % 3600) ~/ 60; // Remaining minutes after hours

      String hourText = hours > 1 ? "$hours hrs " : "$hours hr ";
      String minuteText = minutes > 0 ? " $minutes min" : "";

      return hourText + minuteText.trim(); // Combine hours and minutes
    }
  }

  static String twoDigits(int value) =>
      value.toString().padLeft(2, StringsResource.STR_ZERO);

  static double getFileSizeString({required int bytes, int decimals = 0}) {
    if (bytes <= 0) return 0;
    final kb = bytes / 1024;
    final mb = kb / 1024;
    return mb;
  }

  static String getDate(int timestamp) {
    DateTime date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    DateFormat formatter = DateFormat('EEEE, MMMM d');
    return formatter.format(date);
  }

  static String getDateInString(String timestampString) {
    // Convert the string timestamp to an integer
    int timestamp = int.parse(timestampString);

    // Create a DateTime object from the timestamp
    DateTime date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);

    // Format the DateTime object to a string
    DateFormat formatter = DateFormat('d MMM yyyy');
    return formatter.format(date);
  }

  static int getDaysInCurrentMonth(DateTime date) {
    final lastDayOfMonth = DateTime(date.year, date.month + 1, 0);
    return lastDayOfMonth.day;
  }

  Future<BitmapDescriptor> getRoundedMarkerIcon(String imageUrl) async {
    final http.Response response = await http.get(Uri.parse(imageUrl));
    if (response.statusCode == 200) {
      final Uint8List imageData = response.bodyBytes;
      final ui.Codec codec = await ui.instantiateImageCodec(imageData);
      final ui.FrameInfo frameInfo = await codec.getNextFrame();
      final ui.Image image = frameInfo.image;

      final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
      final Canvas canvas = Canvas(pictureRecorder);
      final Paint paint = Paint();
      final Paint whiteBorderPaint = Paint()
        ..color = ColorsResource.whiteColor
        ..style = PaintingStyle.fill;
      final Paint outerBorderPaint = Paint()
        ..color = ColorsResource.bluePrimaryColor.withAlpha(
            (0.2 * 255).toInt()) // You can change this to any color you like
        ..style = PaintingStyle.fill;

      const double outerBorderWidth = 20.0; // Reduced from 30.0 to 20.0
      const double whiteBorderWidth = 5.0; // Reduced from 10.0 to 7.0
      const double size = 80.0; // Reduced total size
      const double innerSize = size - outerBorderWidth * 2;
      const double imageSize = innerSize - whiteBorderWidth * 2;
      const Radius outerRadius = Radius.circular(size / 2);
      const Radius innerRadius = Radius.circular(innerSize / 2);
      const Radius imageRadius = Radius.circular(imageSize / 2);

      // Draw outer border
      final Rect outerBorderRect = Rect.fromLTWH(0.0, 0.0, size, size);
      final RRect outerBorderRRect = RRect.fromRectAndCorners(
        outerBorderRect,
        topLeft: outerRadius,
        topRight: outerRadius,
        bottomLeft: outerRadius,
        bottomRight: outerRadius,
      );
      canvas.drawRRect(outerBorderRRect, outerBorderPaint);

      // Draw white border
      final Rect whiteBorderRect = Rect.fromLTWH(
          outerBorderWidth, outerBorderWidth, innerSize, innerSize);
      final RRect whiteBorderRRect = RRect.fromRectAndCorners(
        whiteBorderRect,
        topLeft: innerRadius,
        topRight: innerRadius,
        bottomLeft: innerRadius,
        bottomRight: innerRadius,
      );
      canvas.drawRRect(whiteBorderRRect, whiteBorderPaint);

      // Draw rounded image
      final Rect imageRect = Rect.fromLTWH(
        outerBorderWidth + whiteBorderWidth,
        outerBorderWidth + whiteBorderWidth,
        imageSize,
        imageSize,
      );
      final RRect imageRRect = RRect.fromRectAndCorners(
        imageRect,
        topLeft: imageRadius,
        topRight: imageRadius,
        bottomLeft: imageRadius,
        bottomRight: imageRadius,
      );
      paint.shader = ImageShader(
        image,
        TileMode.clamp,
        TileMode.clamp,
        Matrix4.identity().storage,
      );
      canvas.drawRRect(imageRRect, paint);

      final ui.Image finalImage = await pictureRecorder
          .endRecording()
          .toImage(size.toInt(), size.toInt());
      final ByteData? byteData =
          await finalImage.toByteData(format: ui.ImageByteFormat.png);
      final Uint8List finalImageData = byteData!.buffer.asUint8List();

      return BitmapDescriptor.bytes(finalImageData);
    } else {
      throw Exception('Failed to load image');
    }
  }



  static String getBar(String mode) {
    switch (mode) {
      case "CAR":
        return ImagesResource.BAR_RED_ICON;
      case "BUS":
        return ImagesResource.BLUE_BAR_ICON;
      case "WALK":
        return ImagesResource.YELLOW_BAR_ICON;
      case "TRAIN":
        return ImagesResource.BLUE_BAR_ICON;
      case "BICYCLE":
        return ImagesResource.MEHROON_BAR_ICON;
      default:
        return ''; // Make sure to handle unknown modes
    }
  }

  static String getFirstThreeWords(String text) {
    List<String> words = text.split(' ');
    if (words.length <= 3) {
      return text;
    } else {
      return '${words.sublist(0, 3).join(' ')}...';
    }
  }

  String formatTimestampWithDay(int? timestamp) {
    if (timestamp == null) {
      return "Invalid timestamp";
    }

    DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    DateTime now = DateTime.now();
    DateTime todayStart = DateTime(now.year, now.month, now.day);
    DateTime sevenDaysAgo = todayStart.subtract(Duration(days: 7));

    if (dateTime.isAfter(todayStart)) {
      // Timestamp is from today
      return "Today";
    } else if (dateTime.isAfter(todayStart.subtract(Duration(days: 1))) &&
        dateTime.isBefore(todayStart)) {
      // Timestamp is from yesterday
      return "Yesterday";
    } else if (dateTime.isAfter(sevenDaysAgo) &&
        dateTime.isBefore(todayStart.subtract(Duration(days: 1)))) {
      // Timestamp is from 1 to 7 days ago
      int daysAgo = todayStart.difference(dateTime).inDays;
      return "$daysAgo days ago";
    } else {
      // For dates older than 7 days
      return "One Week ago";
    }
  }

  String formatTimestampWithHours(int? timestamp) {
    if (timestamp == null) {
      return "Invalid timestamp";
    }

    DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    DateTime now = DateTime.now();
    DateTime todayStart = DateTime(now.year, now.month, now.day);
    DateTime oneHourAgo = now.subtract(Duration(hours: 1));
    DateTime twoHoursAgo = now.subtract(Duration(hours: 2));
    DateTime threeHoursAgo = now.subtract(Duration(hours: 3));
    DateTime oneDayAgo = now.subtract(Duration(days: 1));
    DateTime twoDaysAgo = now.subtract(Duration(days: 2));

    if (dateTime.isAfter(todayStart) && dateTime.isAfter(oneHourAgo)) {
      // Timestamp is within the last hour of today
      return "1h";
    } else if (dateTime.isAfter(oneHourAgo) && dateTime.isBefore(todayStart)) {
      // Timestamp is from the last 1 to 2 hours
      return "2h";
    } else if (dateTime.isAfter(twoHoursAgo) && dateTime.isBefore(todayStart)) {
      // Timestamp is from the last 3 hours to 24 hours ago
      return "${now.difference(dateTime).inHours}h";
    } else if (dateTime.isAfter(oneDayAgo) && dateTime.isBefore(twoDaysAgo)) {
      // Timestamp is from exactly 2 days ago
      return "2 Days Ago";
    } else if (dateTime.isBefore(twoDaysAgo)) {
      // For dates older than 2 days
      String dayOfWeek = DateFormat('EEEE').format(dateTime);
      return "$dayOfWeek";
    } else {
      // Fallback case for unhandled dates
      return "Date Out of Range";
    }
  }

  static int convertDateTimeToMilliseconds(DateTime dateTime) {
    return dateTime.toUtc().millisecondsSinceEpoch;
  }

  static String getCurrentFormattedDate() {
    // Get the current date and time
    DateTime now = DateTime.now();

    // Define the format
    DateFormat dateFormat = DateFormat('EEEE, MMMM d');

    // Format the current date
    String formattedDate = dateFormat.format(now);

    return formattedDate;
  }
}
