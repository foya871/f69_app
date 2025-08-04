import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/short_widget/theme_circle_cell.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/extension.dart';
import 'home_tab_videos_with_sort_widget.dart';
import 'home_tab_videos_with_theme_circle_controller.dart';

class HomeTabVideosWithThemeCircleWidget extends HomeTabVideosWithSortWidget<
    HomeTabVideosWithThemeCircleController> {
  const HomeTabVideosWithThemeCircleWidget(
      {super.key, required super.controllerTag});

  Widget _buildThemes(HomeTabVideosWithThemeCircleController _) => Obx(() {
        final rows = _.themes.slices(6);
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: rows
              .map((e) => Row(
                    children: e
                        .map((model) => ThemeCircleCell.normal(
                              model: model,
                              onTap: () => Get.toTheme(
                                model.themeId,
                                videoMark: _.classify.videoMark,
                              ),
                            ).marginBottom(10.0.w))
                        .toList()
                        .joinWidth(8.w),
                  ))
              .toList(),
        );
      });

  @override
  Widget? buildSliverHeader() =>
      _buildThemes(controller).baseMarginHorizontal.sliver;
}
