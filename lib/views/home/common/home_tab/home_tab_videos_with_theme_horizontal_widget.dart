import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/short_widget/theme_horizontal_cell.dart';
import '../../../../utils/extension.dart';
import 'home_tab_videos_with_sort_widget.dart';
import 'home_tab_videos_with_theme_horizontal_controller.dart';

class HomeTabVideosWithThemeHorizontalWidget
    extends HomeTabVideosWithSortWidget<
        HomeTabVideosWithThemeHorizontalController> {
  const HomeTabVideosWithThemeHorizontalWidget(
      {super.key, required super.controllerTag});

  Widget _buildThemes(HomeTabVideosWithThemeHorizontalController _) => Obx(() {
        final rows = _.themes.slices(4);
        return Column(
          children: rows
              .map(
                (e) => Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: e
                      .map((model) => ThemeHorizontalCell(
                            model: model,
                            videoMark: _.classify.videoMark,
                          ))
                      .toList()
                      .joinWidth(6.w),
                ),
              )
              .toList(),
        );
      });

  @override
  Widget? buildSliverHeader() =>
      _buildThemes(controller).baseMarginHorizontal.sliver;
}
