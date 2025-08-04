/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-12-20 21:29:56
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-20 21:47:40
 * @FilePath: /f69_app/lib/src/views/home/views/menu/home_menu.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/search/search_classify_entrance.dart';
import 'package:f69_app/views/search/search_me_collect.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('菜单'),
      ),
      body: const Column(
        children: [
          SearchClassifyEntrance(),
          SearchMeCollect(),
        ],
      ).marginHorizontal(10.w),
    );
  }
}
