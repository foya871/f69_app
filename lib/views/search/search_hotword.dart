/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-19 17:08:20
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-08-29 10:01:33
 * @FilePath: /f69_app/lib/src/modules/search/search_hotword.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/http/service/api_service.dart';

import 'package:f69_app/views/search/search_controller.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchHotWord extends StatefulWidget {
  const SearchHotWord({
    super.key,
  });

  @override
  State<SearchHotWord> createState() => _SearchHotWord();
}

class _SearchHotWord extends State<SearchHotWord> {
  var words = [];

  Future initdata() async {
    final activitys = await httpInstance.get(
      url: 'video/hot/list',
    );
    if (!mounted) return;
    setState(() {
      words = activitys['data'] ?? [];
    });
  }

  @override
  void initState() {
    initdata();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final searchvc = Get.find<SearchPageController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          alignment: Alignment.centerLeft,
          margin: EdgeInsets.only(top: 20.w, bottom: 10.w),
          child: Text(
            '热门搜索',
            style: TextStyle(
                color: Colors.white,
                fontSize: 14.w,
                fontWeight: FontWeight.w600),
          ),
        ),
        Wrap(
          spacing: 8.w,
          runSpacing: 10.w,
          alignment: WrapAlignment.start,
          children: words
              .map((e) => GestureDetector(
                    onTap: () {
                      searchvc.addHistory(e['hotTitle']);
                      Get.toNamed(Routes.searchresult,
                          arguments: e['hotTitle']);
                    },
                    child: Container(
                      height: 30.w,
                      padding:
                          EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.w),
                      decoration: BoxDecoration(
                          color: COLOR.hexColor('#1c182d'),
                          borderRadius: BorderRadius.circular(15.w)),
                      child: Text(
                        e['hotTitle'],
                        style: TextStyle(color: Colors.white, fontSize: 13.w),
                      ),
                    ),
                  ))
              .toList(),
        )
      ],
    );
  }
}
