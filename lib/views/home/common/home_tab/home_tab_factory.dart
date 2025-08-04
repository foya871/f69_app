import 'package:f69_app/model/home/home_models.dart';
import 'package:get/get.dart';

import '../../../../utils/enum.dart';
import 'home_tab_base_widget.dart';
import 'home_tab_empty_widget.dart';
import 'home_tab_stations_blogger_controller.dart';
import 'home_tab_stations_blogger_widget.dart';
import 'home_tab_stations_general_controller.dart';
import 'home_tab_stations_general_widget.dart';
import 'home_tab_stations_tuijian_controller.dart';
import 'home_tab_stations_tuijian_widget.dart';
import 'home_tab_videos_by_theme_circle_controller.dart';
import 'home_tab_videos_by_theme_circle_widget.dart';
import 'home_tab_videos_with_theme_circle_controller.dart';
import 'home_tab_videos_with_theme_circle_widget.dart';
import 'home_tab_videos_with_theme_horizontal_controller.dart';
import 'home_tab_videos_with_theme_horizontal_widget.dart';
import 'home_tab_videos_with_theme_text_controller.dart';
import 'home_tab_videos_with_theme_text_widget.dart';

abstract class HomeTabFactory {
  static HomeTabBaseWidget create(HomeClassifyModel classify) {
    final classifyId = classify.classifyId;
    final classifyType = classify.type;
    final tag = _tagBuilder(classifyId);
    return switch (classifyType) {
      HomeClassifyTypeEnum.stations =>
        HomeTabStationsGeneralWidget(controllerTag: tag),
      HomeClassifyTypeEnum.stationsByTuiJian =>
        HomeTabStationsTuijianWidget(controllerTag: tag),
      HomeClassifyTypeEnum.videos ||
      HomeClassifyTypeEnum.videosByFree =>
        HomeTabVideosWithThemeTextWidget(controllerTag: tag),
      HomeClassifyTypeEnum.stationsByBlogger =>
        HomeTabStationsBloggerWidget(controllerTag: tag),
      HomeClassifyTypeEnum.videosWithThemeHorizontal =>
        HomeTabVideosWithThemeHorizontalWidget(controllerTag: tag),
      HomeClassifyTypeEnum.videosWithThemeCircle =>
        HomeTabVideosWithThemeCircleWidget(controllerTag: tag),
      HomeClassifyTypeEnum.videosByThemeCircle =>
        HomeTabVideosByThemeCircleWidget(controllerTag: tag),
      _ => HomeTabEmptyWidget(controllerTag: tag),
    };
  }

  static String _tagBuilder(int classifyId) => '$classifyId';

  static void bind(HomeClassifyModel classify) {
    final classifyId = classify.classifyId;
    final classifyType = classify.type;
    final tag = _tagBuilder(classifyId);
    switch (classifyType) {
      case HomeClassifyTypeEnum.stations:
        Get.lazyPut(
          () => HomeTabStationsGeneralController(classify: classify),
          tag: tag,
        );
        break;
      case HomeClassifyTypeEnum.stationsByTuiJian:
        Get.lazyPut(
          () => HomeTabStationsTuijianController(classify: classify),
          tag: tag,
        );
        break;
      case HomeClassifyTypeEnum.videos:
      case HomeClassifyTypeEnum.videosByFree:
        Get.lazyPut(
          () => HomeTabVideosWithThemeTextController(classify: classify),
          tag: tag,
        );
        break;
      case HomeClassifyTypeEnum.stationsByBlogger:
        Get.lazyPut(
          () => HomeTabStationsBloggerController(classify: classify),
          tag: tag,
        );
        break;
      case HomeClassifyTypeEnum.videosWithThemeHorizontal:
        Get.lazyPut(
          () => HomeTabVideosWithThemeHorizontalController(classify: classify),
          tag: tag,
        );
        break;
      case HomeClassifyTypeEnum.videosWithThemeCircle:
        Get.lazyPut(
          () => HomeTabVideosWithThemeCircleController(classify: classify),
          tag: tag,
        );
        break;
      case HomeClassifyTypeEnum.videosByThemeCircle:
        Get.lazyPut(
          () => HomeTabVideosByThemeCircleController(classify: classify),
          tag: tag,
        );
        break;
      default:
        assert(false, 'unknown home classifyType $classifyType');
    }
  }
}
