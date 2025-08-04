import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/short_widget/theme_text_expandable_view.dart';
import 'home_tab_videos_with_sort_widget.dart';
import 'home_tab_videos_with_theme_text_controller.dart';

class HomeTabVideosWithThemeTextWidget
    extends HomeTabVideosWithSortWidget<HomeTabVideosWithThemeTextController> {
  const HomeTabVideosWithThemeTextWidget(
      {super.key, required super.controllerTag});

  @override
  Widget? buildSliverHeader() => SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        sliver: Obx(() => ThemeTextSliverView(
              controller.themes(),
              videoMark: controller.classify.videoMark,
            )),
      );
}
