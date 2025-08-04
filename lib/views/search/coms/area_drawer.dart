/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-21 10:30:28
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-09-13 18:56:58
 * @FilePath: /f69_app/lib/src/modules/search/coms/area_drawer.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/views/search/coms/country_controller.dart';

import 'package:f69_app/utils/color.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AreaDrawer extends StatefulWidget {
  final int type;

  const AreaDrawer({super.key, required this.type});

  @override
  State<AreaDrawer> createState() => _AreaDrawer();
}

class _AreaDrawer extends State<AreaDrawer> {
  final starListvc = Get.put<CountryController>(CountryController());
  static const countrys = ['全部', '中国', '日本', '韩国', '欧美', '台湾'];
  static const genders = [
    {'n': '全部', 'p': 0},
    {'n': '女性', 'p': 1},
    {'n': '男性', 'p': 2},
    {'n': '中性', 'p': 3}
  ];
  static const busts = [
    '全部',
    'A',
    'B',
    'C',
    'D',
    'E',
    'F',
    'G',
    'H',
    'I',
    'J',
    'K',
    'L',
    'M',
    'N',
    'O',
    'P',
    'Q',
    'R',
    'S',
    'T',
    'U',
    'V',
    'W',
    'X',
    'Y',
    'Z'
  ];

  var params = {'area': '全部', 'firstLetter': '全部', 'gender': 0};
  @override
  void initState() {
    params = {...starListvc.params};
    super.initState();
  }

  Widget _buildTitle(String title) {
    return Container(
      alignment: Alignment.centerLeft,
      height: 45.w,
      padding: EdgeInsets.only(left: 20.w),
      child: Text(
        title,
        style: TextStyle(
            color: Colors.white, fontSize: 15.w, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildList(List<String> list, String str) {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      spacing: 10.w,
      runSpacing: 12.w,
      children: list.map((v) {
        return GestureDetector(
          onTap: () {
            setState(() {
              params[str] = v;
            });
          },
          child: Container(
            width: 80.w,
            height: 32.w,
            alignment: Alignment.center,
            decoration: str == 'area'
                ? BoxDecoration(
                    color: params['area'] == v
                        ? COLOR.hexColor('#eb29c6')
                        : COLOR.hexColor('#1c182d'),
                    borderRadius: BorderRadius.circular(16.w))
                : BoxDecoration(
                    color: params['firstLetter'] == v
                        ? COLOR.hexColor('#eb29c6')
                        : COLOR.hexColor('#1c182d'),
                    borderRadius: BorderRadius.circular(16.w)),

            child: Text(
              v,
              style: TextStyle(color: Colors.white, fontSize: 13.w),
            ),
            // ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildGenders(List list) {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      spacing: 10.w,
      runSpacing: 12.w,
      children: list.map((v) {
        return GestureDetector(
          onTap: () {
            setState(() {
              params['gender'] = v['p'];
            });
          },
          child: Container(
            width: 80.w,
            height: 32.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: params['gender'] == v['p']
                    ? COLOR.hexColor('#eb29c6')
                    : COLOR.hexColor('#1c182d'),
                borderRadius: BorderRadius.circular(16.w)),

            child: Text(
              v['n'],
              style: TextStyle(color: Colors.white, fontSize: 13.w),
            ),
            // ),
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 290.w,
      shape: const Border(),
      backgroundColor: COLOR.hexColor('#110e1f'),
      child: SafeArea(
        child: Flex(
          direction: Axis.vertical,
          children: [
            Expanded(
                child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildTitle('国家地区'),
                  _buildList(countrys, 'area'),
                  Offstage(
                    offstage: widget.type == 3,
                    child: Column(
                      children: [
                        _buildTitle('性别'),
                        _buildGenders(genders),
                        _buildTitle('首字母'),
                        _buildList(busts, 'firstLetter'),
                      ],
                    ),
                  ),
                ],
              ),
            )),
            Container(
              width: 290.w,
              padding: EdgeInsets.only(
                  left: 20.w,
                  right: 10.w,
                  top: 10.w,
                  bottom: kIsWeb ? 34.w : 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                      onPressed: () {
                        starListvc.changeParams(
                            {'area': '全部', 'firstLetter': '全部', 'gender': 0});
                        setState(() {
                          params = {
                            'area': '全部',
                            'firstLetter': '全部',
                            'gender': 0
                          };
                        });
                        Scaffold.of(context).closeEndDrawer();
                      },
                      style: ElevatedButton.styleFrom(
                          minimumSize: Size(124.w, 32.w),
                          backgroundColor: COLOR.hexColor('#1c182d')),
                      child: Text(
                        '重置',
                        style: TextStyle(color: Colors.white, fontSize: 13.w),
                      )),
                  ElevatedButton(
                      onPressed: () {
                        starListvc.changeParams(params);

                        Scaffold.of(context).closeEndDrawer();
                      },
                      style: ElevatedButton.styleFrom(
                          minimumSize: Size(124.w, 32.w),
                          backgroundColor: COLOR.hexColor('#eb29c6')),
                      child: Text(
                        '确定',
                        style: TextStyle(color: Colors.white, fontSize: 13.w),
                      ))
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
