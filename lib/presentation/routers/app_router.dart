import 'package:dio/dio.dart';
import 'package:drivelink/presentation/routers/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../dataProvider/network/network_api_client.dart';
import '../../dataProvider/network/network_interceptor.dart';
import '../../helper/constant/constants_resource.dart';
import '../../helper/flavours/flavor_config.dart';
import '../../repository/data_manager.dart';


class AppRouter {
  AppRouter({required this.packageInfo}) {
    dataManager = DataManager(
      networkApiClient: NetworkApiClient(
        Dio(
          (BaseOptions(
            contentType: ConstantsResource.CONTENT_TYPE,
            headers: {
              "Accept": ConstantsResource.CONTENT_TYPE,
              "api-key": FlavorConfig.instance?.values.apiKey,
            },
            baseUrl: FlavorConfig.instance?.values.apiBaseUrl ?? ""
          )),
        )..interceptors.add(NetworkInterceptor()),
      ),
    );
  }


  final PackageInfo packageInfo;
  late DataManager dataManager;

  Route? generateRoute(RouteSettings routeSettings) {
    String route = routeSettings.name ?? "";
    switch (route) {

      default:
        return null;
    }
  }

  void dispose() {}
}
