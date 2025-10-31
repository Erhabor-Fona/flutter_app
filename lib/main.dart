import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:drivelink/presentation/routers/app_router.dart';
import 'package:drivelink/presentation/routers/routes.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'businessLogic/app_bloc_observer.dart';
import 'helper/constant/common_keys.dart';
import 'helper/constant/constants_resource.dart';
import 'helper/constant/dimensions_resource.dart';
import 'helper/constant/flavors_resource.dart';
import 'helper/flavours/main_acceptance.dart';
import 'helper/flavours/main_dev.dart';
import 'helper/flavours/main_production.dart';
import 'helper/flavours/main_staging.dart';
import 'helper/theme/theme/app_theme.dart';
import 'helper/utils/hive_utils.dart';
import 'helper/utils/svg_utils.dart';
import 'helper/utils/utils.dart';

void main() async {
  runZonedGuarded(() async {
    WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
    FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
    await Firebase.initializeApp();
    await HiveBox().openBoxes();

    HiveBox().setValue(key: CommonKeys.SYNC_SUCCESS, value: false);
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String packageName = packageInfo.packageName;
    Utils.console("Package Name => $packageName");
    Bloc.observer = AppBlocObserver();
    SvgUtils.preCacheSVGs();

    if (!kDebugMode) {
      FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
    }

    if (packageName == FlavorsResource.STAGING_PACKAGE_NAME) {
      return stagingMain(packageInfo);
    } else if (packageName == FlavorsResource.ACCEPTANCE_PACKAGE_NAME) {
      return acceptanceMain(packageInfo);
    } else if (packageName == FlavorsResource.DEVELOPMENT_PACKAGE_NAME) {
      return developmentMain(packageInfo);
    } else {
      return productionMain(packageInfo);
    }
  }, (error, stack) {
    if (!kDebugMode) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    } else {
      Utils.console('Error not recorded:\n $error \n $stack');
    }
  });
}

void mainCommon() async {
  FlutterNativeSplash.remove();
}

final GlobalKey<NavigatorState> globalNavigator = GlobalKey<NavigatorState>();

class MyApp extends StatefulWidget {
  const MyApp({Key? key, required this.appRouter}) : super(key: key);

  final AppRouter appRouter;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    ScreenUtil.init(
      context,
      designSize: const Size(
        ConstantsResource.SCREEN_WIDTH,
        ConstantsResource.SCREEN_HEIGHT,
      ),
    );
    return MaterialApp(
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler:  const TextScaler.linear(Dim.D_1)),
          child: child ?? Container(),
        );
      },
      initialRoute: SPLASH_SCREEN_ROUTE,
      debugShowCheckedModeBanner: false,
      navigatorKey: globalNavigator,
      theme: AppTheme.themeData,
      onGenerateRoute: widget.appRouter.generateRoute,
    );
  }

  @override
  void dispose() {
    widget.appRouter.dispose();
    super.dispose();
  }
}


