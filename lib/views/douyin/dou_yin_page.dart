import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../components/app_bar/extend_transparent_app_bar.dart';
import '../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../generate/app_image_path.dart';
import '../../routes/routes.dart';
import '../../utils/color.dart';
import '../../utils/extension.dart';
import 'discover/dou_yin_discover_tab.dart';
import 'dou_yin_page_controller.dart';
import 'short_video_player/short_video_player_page.dart';

class DouYinPage extends GetView<DouYinPageController> {
  const DouYinPage({super.key});

  List<String> get tabs => DouYinPageController.tabs;

  Widget _buildTabBar() => SizedBox(
        width: 110.w,
        child: TabBar(
          controller: controller.tabController,
          tabs: tabs.map((e) => Text(e)).toList(),
          indicatorColor: COLOR.transparent,
          indicator: const EasyFixedIndicator(height: 0, width: 0),
          indicatorWeight: 0,
          dividerHeight: 0,
          labelStyle: TextStyle(
            color: COLOR.white,
            fontSize: 17.w,
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: TextStyle(
            fontSize: 17.w,
            fontWeight: FontWeight.w500,
            color: COLOR.white.withValues(alpha: 0.5),
          ),
          labelPadding: EdgeInsets.zero,
        ),
      );

  Widget _buildTabBarView(double topHeight) => TabBarView(
        controller: controller.tabController,
        children: [
          const ShortVideoPlayerPage.remote().keepAlive,
          const DouYinDiscoverTab().marginTop(topHeight).keepAlive,
        ],
      );

  AppBar _buildAppBar() => ExtendTransparentAppBar(
        title: _buildTabBar(),
        centerTitle: true,
        actions: [
          Image.asset(
            AppImagePath.short_search,
            width: 20.w,
            height: 20.w,
          ).baseMarginR.onTap(() => Get.toNamed(Routes.search))
        ],
      );

  @override
  Widget build(BuildContext context) {
    final appBar = _buildAppBar();
    final topHeight =
        ScreenUtil().statusBarHeight + appBar.preferredSize.height;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(),
      body: _buildTabBarView(topHeight),
    );
  }
}
