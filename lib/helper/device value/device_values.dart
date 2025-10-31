import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'device_data.dart';

class DeviceValues {
  Future<DeviceData> getDeviceValue() async {
    String? fcmToken = "";
    try {
      fcmToken = await FirebaseMessaging.instance.getToken();
    } catch (e) {
      ///TODO remove this dummy token when implementing notifications
      fcmToken = "dummy_token${DateTime
          .now()
          .microsecondsSinceEpoch}";
    }
    String? id;
    String? name;
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      var iosDeviceInfo = await deviceInfo.iosInfo;
      id = iosDeviceInfo.identifierForVendor;
      name = iosDeviceInfo.name;
    } else if (Platform.isAndroid) {
      var androidDeviceInfo = await deviceInfo.androidInfo;
      name = androidDeviceInfo.model;
      id = androidDeviceInfo.id;
    }

    DeviceData deviceData =
    DeviceData(fcmToken: fcmToken ?? '', id: id ?? '', name: name ?? '');
    return deviceData;
  }
}
