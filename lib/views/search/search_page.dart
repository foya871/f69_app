/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-19 14:04:12
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2025-01-04 16:01:40
 * @FilePath: /f69_app/lib/src/modules/search/search_page.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/components/ad_banner/universal_banner.dart';

import 'package:f69_app/views/search/search_controller.dart';
import 'package:f69_app/views/search/search_history.dart';
import 'package:f69_app/views/search/search_hot_play.dart';
import 'package:f69_app/views/search/search_hotword.dart';

import 'package:f69_app/routes/routes.dart';

import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  Widget _buildTitle() {
    return Container(
      alignment: Alignment.centerLeft,
      margin: EdgeInsets.only(top: 20.w, bottom: 10.w),
      child: Text(
        '近期热播视频',
        style: TextStyle(
            color: Colors.white, fontSize: 14.w, fontWeight: FontWeight.w600),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController searchTextController = TextEditingController();
    final searchvc = Get.find<SearchPageController>();
    void handleSearch([String? v]) {
      if (searchTextController.text.isEmpty && v == null) return;
      String word = v ?? searchTextController.text;
      searchvc.addHistory(word);
      Get.toNamed(Routes.searchresult, arguments: word);
    }

    return Scaffold(
      backgroundColor: COLOR.hexColor('#110e1f'),
      appBar: AppBar(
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
                style:
                    TextStyle(color: COLOR.hexColor('#eb29c6'), fontSize: 14.w),
              ),
            )
          ],
        ),
        backgroundColor: COLOR.hexColor('#110e1f'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            height: 1.0,
            color: COLOR.hexColor('#393549'),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: 20.w),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: UniversalBanner(
                  adress: AdPlaceNameEnum.SEARCH_BANNER,
                ),
              ),
              const SearchHistory(),
              const SearchHotWord(),
              _buildTitle(),
              const SearchHotPlay()
            ],
          ),
        ),
      ),
    );
  }
}
