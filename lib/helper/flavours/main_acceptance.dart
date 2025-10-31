import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../main.dart';
import '../../presentation/routers/app_router.dart';
import '../constant/flavors_resource.dart';
import 'flavor_config.dart';

void acceptanceMain(PackageInfo packageInfo) {
  FlavorConfig(
      flavor: Flavor.acceptance,
      values: FlavorValues(
          apiBaseUrl: FlavorsResource.ACCEPTANCE_BASE_URL,
          apiKey: FlavorsResource.ACCEPTANCE_API_KEY));

  mainCommon();
  AppRouter appRouter = AppRouter(packageInfo: packageInfo);
  return runApp(MyApp(appRouter: appRouter));
}
