/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-19 19:16:35
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-21 14:48:22
 * @FilePath: /f69_app/lib/views/search/search_me_collect.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchMeCollect extends StatelessWidget {
  const SearchMeCollect({super.key});

  @override
  Widget build(BuildContext context) {
    var items = [
      {
        'ic': AppImagePath.search_ic_collect,
        'type': 1,
        'name': '我的收藏',
      },
      {
        'ic': AppImagePath.search_ic_history,
        'type': 2,
        'name': '我的浏览',
      },
    ];
    void toPage(v) {
      if (v['type'] == 1) {
        Get.toNamed(Routes.favorite);
      } else {
        Get.toNamed(Routes.watch);
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          alignment: Alignment.centerLeft,
          margin: EdgeInsets.only(top: 20.w, bottom: 10.w),
          child: Text(
            '我的收藏',
            style: TextStyle(fontSize: 15.w, color: Colors.white),
          ),
        ),
        Container(
          height: 80.w,
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
              color: COLOR.hexColor('#1c182d'),
              borderRadius: BorderRadius.circular(8.w)),
          child: Flex(
            direction: Axis.vertical,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: items
                .map((v) => GestureDetector(
                      onTap: () {
                        toPage(v);
                      },
                      child: Flex(
                        direction: Axis.horizontal,
                        children: [
                          Image.asset(
                            '${v['ic']}',
                            width: 20.w,
                          ),
                          Padding(padding: EdgeInsets.only(left: 8.w)),
                          Expanded(
                              child: Text(
                            '${v['name']}',
                            style:
                                TextStyle(color: Colors.white, fontSize: 13.w),
                          )),
                          Icon(
                            color: const Color.fromRGBO(255, 255, 255, 0.6),
                            size: 22.w,
                            Icons.navigate_next,
                          ),
                        ],
                      ),
                    ))
                .toList(),
          ),
        )
      ],
    );
  }
}
