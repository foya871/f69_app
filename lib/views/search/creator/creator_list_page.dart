/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-21 10:02:52
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-09-13 16:38:09
 * @FilePath: /f69_app/lib/src/modules/search/creator/creator_list_page.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/views/search/coms/area_drawer.dart';
import 'package:f69_app/views/search/coms/country_controller.dart';
import 'package:f69_app/views/search/starlist/star_atten_data.dart';

import 'package:f69_app/views/search/starlist/star_list_data.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CreatorListPage extends StatefulWidget {
  const CreatorListPage({super.key});

  @override
  State createState() => _CreatorListPage();
}

class _CreatorListPage extends State<CreatorListPage>
    with SingleTickerProviderStateMixin {
  final _tabs = [
    {'name': '我关注的', 'type': 0},
    {'name': '最新收录', 'type': 1},
    {'name': '片量最多', 'type': 2},
    {'name': '最高人气', 'type': 3}
  ];
  late TabController tabController;
  final starListvc = Get.put<CountryController>(CountryController());
  var activeTab = 1;
  @override
  void initState() {
    tabController = TabController(
        length: _tabs.length, vsync: this, initialIndex: 1)
      ..addListener(() {
        if (tabController.index.toDouble() == tabController.animation?.value) {
          activeTab = tabController.index;
          starListvc.changeActiveIdx(tabController.index);
        }
      });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: _tabs.length,
        child: Scaffold(
          endDrawer: const AreaDrawer(
            type: 1,
          ),
          backgroundColor: COLOR.hexColor('#110e1f'),
          appBar: AppBar(
            elevation: 0,
            title: const Text(
              "创作者列表",
            ),
            actions: [
              Obx(
                () => starListvc.activeIdx.value != 0
                    ? SizedBox(
                        child: Builder(builder: (context) {
                          return GestureDetector(
                            onTap: () {
                              Scaffold.of(context).openEndDrawer();
                            },
                            child: Row(
                              children: [
                                Text(
                                  '筛选',
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 14.w),
                                ),
                                const Icon(
                                  Icons.filter_alt,
                                )
                              ],
                            ),
                          );
                        }),
                      )
                    : const SizedBox.shrink(),
              )
            ],
            backgroundColor: COLOR.hexColor('#110e1f'),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(kToolbarHeight),
              child: Column(
                children: [
                  Container(
                    height: 1.0,
                    color: COLOR.hexColor('#393549'),
                  ),
                  TabBar(
                      isScrollable: true,
                      tabAlignment: TabAlignment.center,
                      controller: tabController,
                      labelColor: COLOR.hexColor('#eb29c6'),
                      unselectedLabelColor: Colors.white,
                      indicatorColor: COLOR.hexColor('#eb29c6'),
                      labelStyle: TextStyle(fontSize: 15.w),
                      dividerColor: Colors.transparent,
                      indicator: UnderlineTabIndicator(
                          borderSide: BorderSide(
                              width: 2.w,
                              color: COLOR.hexColor('#eb29c6')), //高度和颜色
                          insets: EdgeInsets.only(
                              left: 20.w, right: 20.w) //左右间距反向设置长度
                          ),
                      tabs:
                          _tabs.map((v) => Tab(text: '${v['name']}')).toList()),
                ],
              ),
            ),
          ),
          body: TabBarView(
            controller: tabController,
            children: _tabs.map((v) {
              return Container(
                  color: COLOR.hexColor('#110e1f'),
                  child: v['type'] == 0
                      ? const StarAttenData(upType: 1)
                      : StarListData(
                          type: v['type'],
                          upType: 1,
                        ));
            }).toList(),
          ),
        ));
  }
}
