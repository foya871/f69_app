/*
 * @Author: wangdazhuang
 * @Date: 2024-08-26 16:25:58
 * @LastEditTime: 2025-03-05 19:57:33
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/views/main/views/main_page.dart
 */
import 'package:f69_app/components/bottom_float_ad/bottom_float_ad.dart';
import 'package:f69_app/components/navigation_bar/easy_bottom_navigation_bar.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/views/douyin/dou_yin_page.dart';
import 'package:f69_app/views/main/views/pop_scope_page.dart';
import 'package:f69_app/views/main/views/tabs/home_tab/home_tab.dart';
import 'package:f69_app/views/main/controllers/main_controller.dart';
import 'package:f69_app/views/main/views/tabs/mine_tab.dart';
import 'package:f69_app/views/main/views/tabs/race_tab.dart';
import 'package:f69_app/views/main/views/tabs/resource_tab.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lazy_load_indexed_stack/lazy_load_indexed_stack.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  BottomNavigationBarItem _buildBarItem(
      {required String label,
      required String icon,
      required String activeIcon}) {
    return BottomNavigationBarItem(
      label: label,
      icon: Image.asset(icon, width: 26.w, height: 26.w),
      activeIcon: Image.asset(activeIcon, width: 26.w, height: 26.w),
    );
  }

  Widget initTabbar() {
    final homeContoller = Get.find<MainController>();
    return EasyBottomNavigationBar.common(
      currentIndex: homeContoller.currentIndex.value,
      onTap: homeContoller.changeMainTabIndex,
      items: [
        _buildBarItem(
          label: '导航',
          icon: AppImagePath.tabbar_t1,
          activeIcon: AppImagePath.tabbar_t1_y,
        ),
        _buildBarItem(
          label: '视频',
          icon: AppImagePath.tabbar_t2,
          activeIcon: AppImagePath.tabbar_t2_y,
        ),
        _buildBarItem(
          label: '短视频',
          icon: AppImagePath.tabbar_t3,
          activeIcon: AppImagePath.tabbar_t3_y,
        ),
        _buildBarItem(
          label: '暗网',
          icon: AppImagePath.tabbar_t4,
          activeIcon: AppImagePath.tabbar_t4_y,
        ),
        _buildBarItem(
          label: '社区',
          icon: AppImagePath.tabbar_t5,
          activeIcon: AppImagePath.tabbar_t5_y,
        ),
        _buildBarItem(
          label: '我的',
          icon: AppImagePath.tabbar_t6,
          activeIcon: AppImagePath.tabbar_t6_y,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeContoller = Get.find<MainController>();
    return PopScopePage(
      child: SafeArea(
        top: false,
        bottom: kIsWeb ? true : false,
        child: Stack(
          children: [
            Scaffold(
              body: Obx(() => LazyLoadIndexedStack(
                    index: homeContoller.currentIndex.value,
                    preloadIndexes: const [0],
                    children: const [
                      RaceTab(),
                      MainHomeTab(),
                      DouYinPage(),
                      DarkWebHomeTab(), // 暗网
                      ResourceTab(),
                      // ActivityTab(),
                      MineTab(),
                    ],
                  )),
              bottomNavigationBar: Obx(
                () => kIsWeb
                    ? Container(
                        color: COLOR.hexColor('#1c182d'),
                        padding: EdgeInsets.only(bottom: 25.w),
                        child: initTabbar())
                    : initTabbar(),
              ),
            ),
            Positioned(
                bottom: kIsWeb ? 85.w : 80.w, child: const BottomFloatAd())
          ],
        ),
      ),
    );
  }
}
