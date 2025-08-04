import 'package:f69_app/assets/styles.dart';
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/utils/utils.dart';
import 'package:f69_app/views/community/controllers/topic_detail_page_controller.dart';
import 'package:f69_app/views/community/views/community_list_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../generate/app_image_path.dart';

class TopicDetailPage extends GetWidget<TopicDetailPageController> {
  const TopicDetailPage({super.key});

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: IconThemeData(color: COLOR.white),
      backgroundColor: COLOR.transparent,
      titleSpacing: 0,
      title: Obx(() {
        return Text(
          controller.topic.value,
          style: TextStyle(
            color: COLOR.white,
            fontSize: 17.w,
            fontWeight: FontWeight.w600,
          ),
        );
      }),
    );
  }

  Widget _buildHead() {
    return Obx(() {
      return Row(
        children: <Widget>[
          ImageView(
            src: controller.communityTopic.value.logo ?? '',
            width: 68.w,
            height: 68.w,
            borderRadius: Styles.borderRaidus.s,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                controller.communityTopic.value.name ?? '',
                style: TextStyle(
                  fontSize: 14.w,
                  color: COLOR.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Row(
                children: <Widget>[
                  Text(
                    '${Utils.numFmtCh(controller.communityTopic.value.postNum ?? 0)}个帖子',
                    style: TextStyle(
                      fontSize: 12.w,
                      color: COLOR.white60,
                    ),
                  ),
                  Text(
                    '${Utils.numFmtCh(controller.communityTopic.value.fakeWatchTimes ?? 0)}浏览',
                    style: TextStyle(
                      fontSize: 12.w,
                      color: COLOR.white60,
                    ),
                  ).marginOnly(left: 10.w),
                ],
              ),
            ],
          ).marginOnly(left: 10.w),
        ],
      ).marginOnly(left: 10.w, right: 10.w);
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
      ).marginOnly(top: 20.w);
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
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: <Widget>[
          _buildHead(),
          _buildTabBar(),
          Expanded(
            child: _buildTabBarView(),
          ),
        ],
      ),
    );
  }
}
