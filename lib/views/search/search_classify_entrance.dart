/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-19 17:22:17
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-21 14:48:36
 * @FilePath: /f69_app/lib/views/search/search_classify_entrance.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchClassifyEntrance extends StatelessWidget {
  const SearchClassifyEntrance({super.key});

  @override
  Widget build(Object context) {
    var items = [
      {
        'ic': AppImagePath.search_ic_star,
        'type': 1,
        'name': '明星大全',
        'desc': '快来找你的男神女神',
      },
      {
        'ic': AppImagePath.search_ic_star,
        'type': 2,
        'name': '标签分类',
        'desc': '总有你喜欢的类型',
      },
      {
        'ic': AppImagePath.search_ic_producer,
        'type': 3,
        'name': '出品机构',
        'desc': '谁是你最爱的出品方',
      },
      {
        'ic': AppImagePath.search_ic_producer,
        'type': 4,
        'name': '创作者',
        'desc': '更多精彩等你发现',
      },
    ];
    void toPage(v) {
      final type = v['type'];
      if (type == 1) {
        Get.toNamed(Routes.starlist);
      }
      if (type == 2) {
        Get.toNamed(Routes.videotag);
      }
      if (type == 3) {
        Get.toNamed(Routes.producer);
      }
      if (type == 4) {
        Get.toNamed(Routes.creatorlist);
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          alignment: Alignment.centerLeft,
          margin: EdgeInsets.only(top: 20.w, bottom: 10.w),
          child: Text(
            '分类入口',
            style: TextStyle(fontSize: 15.w, color: Colors.white),
          ),
        ),
        Container(
          height: 150.w,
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
                          Text('${v['desc']}',
                              style: TextStyle(
                                  color:
                                      const Color.fromRGBO(255, 255, 255, 0.6),
                                  fontSize: 12.w)),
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
