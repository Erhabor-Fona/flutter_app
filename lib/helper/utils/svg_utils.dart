import 'package:flutter_svg/flutter_svg.dart';

import '../constant/images_resource.dart';

class SvgUtils {
  static const List<SvgAssetLoader> _iconsList = [
    SvgAssetLoader(ImagesResource.HOME_ICON),
    SvgAssetLoader(ImagesResource.HOME_ICON_FILLED),
    SvgAssetLoader(ImagesResource.JOURNEY_ICON),
    SvgAssetLoader(ImagesResource.JOURNEY_ICON_FILLED),
    SvgAssetLoader(ImagesResource.APPOINTMENT_ICON),
    SvgAssetLoader(ImagesResource.APPOINTMENT_ICON_FILLED),
    SvgAssetLoader(ImagesResource.PROFILE_ICON),
    SvgAssetLoader(ImagesResource.PROFILE_ICON_FILLED),
    SvgAssetLoader(ImagesResource.BACK_ICON),
    SvgAssetLoader(ImagesResource.CAMERA_ICON),
    SvgAssetLoader(ImagesResource.OVERLAY_PATTERN),
    SvgAssetLoader(ImagesResource.EYE_ICON),
    SvgAssetLoader(ImagesResource.CALENDAR_ICON),
    SvgAssetLoader(ImagesResource.DROP_DOWN_ICON),
    SvgAssetLoader(ImagesResource.SEARCH_ICON),
    SvgAssetLoader(ImagesResource.SYNC_ICON),
    SvgAssetLoader(ImagesResource.CANCEL_ICON),
    SvgAssetLoader(ImagesResource.NO_CARDS),
    SvgAssetLoader(ImagesResource.DELETE_ICON),
    SvgAssetLoader(ImagesResource.VISA_ICON),
    SvgAssetLoader(ImagesResource.MASTER_CARD_ICON),
    SvgAssetLoader(ImagesResource.BUS_RIDE_ICON),
    SvgAssetLoader(ImagesResource.CAR_RIDE_ICON),
    SvgAssetLoader(ImagesResource.TRAIN_RIDE_ICON),
    SvgAssetLoader(ImagesResource.CYCLE_RIDE_ICON),
    SvgAssetLoader(ImagesResource.WALK_RIDE_ICON),
  ];

  static Future<void> preCacheSVGs() async {
    for (SvgAssetLoader icon in _iconsList) {
      await svg.cache.putIfAbsent(
        icon.cacheKey(null),
        () => icon.loadBytes(null),
      );
    }
  }
}
