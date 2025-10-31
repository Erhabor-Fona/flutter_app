import 'package:hive_flutter/adapters.dart';

import '../../businessLogic/api_request_status.dart';
import '../../main.dart';
import '../../presentation/routers/routes.dart';
import '../../repository/data_manager.dart';
import '../constant/common_keys.dart';
import '../constant/constants_resource.dart';

class HiveBox {
  Future<void> openBoxes() async {
    await Hive.initFlutter();
    await Hive.openBox(ConstantsResource.HIVE_BOX);
    await Hive.openBox(ConstantsResource.ONBOARDING_BOX);
  }

  setValue({required String key, required dynamic value}) async {
    var box = Hive.box(ConstantsResource.HIVE_BOX);
    await box.put(key, value);
  }

  setValueForOnboarding({required String key, required dynamic value}) async {
    var box = Hive.box(ConstantsResource.ONBOARDING_BOX);
    await box.put(key, value);
  }

  getValue({required String key, dynamic defaultValue}) {
    var box = Hive.box(ConstantsResource.HIVE_BOX);
    return box.get(key, defaultValue: defaultValue);
  }

  getValueForOnboarinng({required String key, dynamic defaultValue}) {
    var box = Hive.box(ConstantsResource.ONBOARDING_BOX);
    return box.get(key, defaultValue: defaultValue);
  }

  getPreferenceString() {
    var box = Hive.box(ConstantsResource.ONBOARDING_BOX);
    dynamic value = box.get(CommonKeys.PREFERENCE_KEY);
  }

  deleteValue({required String key}) async {
    var box = Hive.box(ConstantsResource.HIVE_BOX);
    await box.delete(key);
  }

  saveModelAsJson({dynamic model}) {
    if (model == null) return;
    model.toJson().forEach((key, value) {
      if (value != null) {
        HiveBox().setValue(key: key, value: value);
      }
    });
  }

  clearAppSession({ApiRequestStatusFailure? apiRequestStatusFailure,
    DataManager? dataManager}) async {
    var box = Hive.box(ConstantsResource.HIVE_BOX);
    await box.clear();
    globalNavigator.currentState?.pushNamedAndRemoveUntil(
      SIGN_UP_LOGIN_SCREEN_ROUTE,
          (route) => false,
      arguments: apiRequestStatusFailure,
    );
  }
}
