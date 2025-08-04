/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-20 09:55:00
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-08 14:57:47
 * @FilePath: /f69_app/lib/src/modules/search/search_result_page.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/views/search/result/search_blogger_result.dart';
import 'package:f69_app/views/search/search_controller.dart';
import 'package:f69_app/views/search/result/search_video_result.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchResultPage extends StatefulWidget {
  const SearchResultPage({super.key});

  @override
  State createState() => _SearchResultPage();
}

class _SearchResultPage extends State<SearchResultPage>
    with SingleTickerProviderStateMixin {
  TextEditingController searchTextController = TextEditingController();

  final searchvc = Get.find<SearchPageController>();

  late TabController tabController;
  final _tabs = [
    {
      'name': '视频',
      'type': 1,
    },
    {
      'name': '标签',
      'type': 2,
    },
    {
      'name': '创作者',
      'type': 3,
    },
    {
      'name': '出品方',
      'type': 4,
    }
  ];
  var activeTab = 0;

  void handleSearch([String? v]) {
    if (searchTextController.text.isEmpty && v == null) return;
    String words = v ?? searchTextController.text;

    searchvc.addHistory(words);
  }

  @override
  void initState() {
    searchTextController.text = Get.arguments;

    tabController = TabController(length: _tabs.length, vsync: this)
      ..addListener(() {
        if (tabController.index.toDouble() == tabController.animation?.value) {
          activeTab = tabController.index;
        }
      });
    super.initState();
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  initListWidget(type) {
    switch (type) {
      case 1:
      case 2:
        return SearchVideoResult(searchType: type);
      case 3:
      case 4:
        return SearchBloggerResult(
          searchType: type,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: _tabs.length,
        child: Scaffold(
          appBar: AppBar(
            elevation: 0,
            backgroundColor: COLOR.hexColor('#110e1f'),
            automaticallyImplyLeading: false,
            title: Flex(
              direction: Axis.horizontal,
              children: [
                IconButton(
                  iconSize: 22,
                  icon: const Icon(
                    Icons.arrow_back_ios,
                    color: Colors.white,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
                Expanded(
                    child: Container(
                  width: 260.w,
                  height: 32.w,
                  clipBehavior: Clip.hardEdge,
                  alignment: Alignment.center,
                  margin: EdgeInsets.only(right: 17.w),
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.w),
                      color: const Color.fromRGBO(255, 255, 255, 0.1)),
                  child: TextField(
                    style: TextStyle(color: Colors.white, fontSize: 13.w),
                    controller: searchTextController,
                    onSubmitted: (value) {
                      searchvc.addHistory(value);
                      handleSearch(value);
                    },
                    decoration: InputDecoration(
                        isCollapsed: true,
                        hintText: "输入搜索内容",
                        hintStyle: TextStyle(
                            color: const Color.fromRGBO(255, 255, 255, 0.1),
                            fontSize: 13.w),
                        enabledBorder: const UnderlineInputBorder(
                            borderSide:
                                BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
                        focusedBorder: const UnderlineInputBorder(
                            borderSide:
                                BorderSide(color: Color.fromRGBO(0, 0, 0, 0)))),
                  ),
                )),
                GestureDetector(
                  onTap: handleSearch,
                  child: Text(
                    '搜索',
                    style: TextStyle(
                        color: COLOR.hexColor('#eb29c6'), fontSize: 14.w),
                  ),
                )
              ],
            ),
            bottom: PreferredSize(
              // preferredSize: Size.fromHeight(42.w),
              preferredSize: const Size.fromHeight(kToolbarHeight),
              child: Column(
                children: [
                  Container(
                    height: 1.0,
                    color: COLOR.hexColor('#393549'),
                  ),
                  TabBar(
                      controller: tabController,
                      labelColor: COLOR.hexColor('#eb29c6'),
                      unselectedLabelColor: Colors.white,
                      indicatorColor: COLOR.hexColor('#eb29c6'),
                      labelStyle: TextStyle(fontSize: 15.w),
                      dividerColor: Colors.transparent,
                      // dividerColor: Colors.red,
                      dividerHeight: 0.0,
                      // padding: const EdgeInsets.symmetric(horizontal: 0),
                      labelPadding: EdgeInsets.zero,
                      padding: EdgeInsets.zero,
                      indicator: UnderlineTabIndicator(
                          borderSide: BorderSide(
                              width: 2.w,
                              color: COLOR.hexColor('#eb29c6')), //高度和颜色
                          insets: EdgeInsets.only(
                              left: 15.w, right: 15.w) //左右间距反向设置长度
                          ),
                      tabs: _tabs
                          .map((v) => Obx(() => Tab(
                              text:
                                  '${v['name']}(${searchvc.nums[_tabs.indexWhere((n) => n['type'] == v['type'])]})')))
                          .toList()),
                ],
              ),
            ),
          ),
          body: TabBarView(
            controller: tabController,
            children: _tabs.map((v) {
              return Container(
                  color: COLOR.hexColor('#110e1f'),
                  child: initListWidget(v['type']));
            }).toList(),
          ),
        ));
  }
}
