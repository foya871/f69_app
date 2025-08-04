import 'package:f69_app/components/ad_banner/ad_banner.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/community/controllers/community_page_controller.dart';
import 'package:f69_app/views/community/views/community_list_page.dart';
import 'package:f69_app/views/community/views/hot_topic_cell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../generate/app_image_path.dart';

class CommunityPage extends StatelessWidget {
  CommunityPage({super.key});

  final controller = Get.put(CommunityPageController());

  Widget _buildTopic() {
    return Obx(() {
      return Visibility(
        maintainSize: false,
        maintainAnimation: true,
        maintainState: true,
        maintainInteractivity: false,
        visible: controller.topics.isNotEmpty,
        child: Wrap(
          spacing: 7.w,
          runSpacing: 6.w,
          children: controller.topics.map((e) {
            return HotTopicCell(
              data: e,
            );
          }).toList(),
        ).marginOnly(left: 14.w, top: 10.w),
      );
    });
  }

  Widget _buildTabBar() {
    return Obx(() {
      return Row(
        children: <Widget>[
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                '推荐',
                style: TextStyle(
                  color: controller.selectedIndex.value == 0
                      ? COLOR.color_eb29c6
                      : COLOR.white60,
                  fontSize: 14.w,
                  fontWeight: controller.selectedIndex.value == 0
                      ? FontWeight.w500
                      : FontWeight.w400,
                ),
              ).marginOnly(left: 10.w).onOpaqueTap(() {
                controller.setSelectedIndex(0);
              }),
              Visibility(
                maintainSize: true,
                maintainAnimation: true,
                maintainState: true,
                maintainInteractivity: false,
                visible: controller.selectedIndex.value == 0,
                child: Image.asset(
                  AppImagePath.community_community_tab_bar_line,
                  width: 18.w,
                  height: 4.w,
                ).marginOnly(left: 10.w),
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                '最新',
                style: TextStyle(
                  color: controller.selectedIndex.value == 1
                      ? COLOR.color_eb29c6
                      : COLOR.white60,
                  fontSize: 14.w,
                  fontWeight: controller.selectedIndex.value == 1
                      ? FontWeight.w500
                      : FontWeight.w400,
                ),
              ).marginOnly(left: 20.w).onOpaqueTap(() {
                controller.setSelectedIndex(1);
              }),
              Visibility(
                maintainSize: true,
                maintainAnimation: true,
                maintainState: true,
                maintainInteractivity: false,
                visible: controller.selectedIndex.value == 1,
                child: Image.asset(
                  AppImagePath.community_community_tab_bar_line,
                  width: 18.w,
                  height: 4.w,
                ).marginOnly(left: 20.w),
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                '最热',
                style: TextStyle(
                  color: controller.selectedIndex.value == 2
                      ? COLOR.color_eb29c6
                      : COLOR.white60,
                  fontSize: 14.w,
                  fontWeight: controller.selectedIndex.value == 2
                      ? FontWeight.w500
                      : FontWeight.w400,
                ),
              ).marginOnly(left: 20.w).onOpaqueTap(() {
                controller.setSelectedIndex(2);
              }),
              Visibility(
                maintainSize: true,
                maintainAnimation: true,
                maintainState: true,
                maintainInteractivity: false,
                visible: controller.selectedIndex.value == 2,
                child: Image.asset(
                  AppImagePath.community_community_tab_bar_line,
                  width: 18.w,
                  height: 4.w,
                ).marginOnly(left: 20.w),
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                '视频',
                style: TextStyle(
                  color: controller.selectedIndex.value == 3
                      ? COLOR.color_eb29c6
                      : COLOR.white60,
                  fontSize: 14.w,
                  fontWeight: controller.selectedIndex.value == 3
                      ? FontWeight.w500
                      : FontWeight.w400,
                ),
              ).marginOnly(left: 20.w).onOpaqueTap(() {
                controller.setSelectedIndex(3);
              }),
              Visibility(
                maintainSize: true,
                maintainAnimation: true,
                maintainState: true,
                maintainInteractivity: false,
                visible: controller.selectedIndex.value == 3,
                child: Image.asset(
                  AppImagePath.community_community_tab_bar_line,
                  width: 18.w,
                  height: 4.w,
                ).marginOnly(left: 20.w),
              ),
            ],
          ),
        ],
      ).marginOnly(top: 14.w);
    });
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: <Widget>[
        CommunityListPage(
          dataType: 1,
          loadType: 1,
          tabController: controller.tabController,
        ).marginOnly(top: 10.w),
        CommunityListPage(
          dataType: 2,
          loadType: 2,
          tabController: controller.tabController,
        ).marginOnly(top: 10.w),
        CommunityListPage(
          dataType: 3,
          loadType: 3,
          tabController: controller.tabController,
        ).marginOnly(top: 10.w),
        CommunityListPage(
          dataType: 4,
          loadType: 4,
          tabController: controller.tabController,
        ).marginOnly(top: 10.w),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return <Widget>[
          const AdBanner(adress: AdPlaceNameEnum.INDEXBANNER)
              .marginOnly(left: 10.w, right: 15.w)
              .sliver,
          _buildTopic().sliver,
          _buildTabBar().sliver,
        ];
      },
      body: _buildTabBarView(),
    );
  }
}
