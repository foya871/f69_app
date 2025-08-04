/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-27 14:36:38
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-08-31 09:28:01
 * @FilePath: /f69_app/lib/src/components/no_more/no_data.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../generate/app_image_path.dart';

class NoData extends StatelessWidget {
  final String tips;
  const NoData({super.key, this.tips = '空空如也~'});

  const NoData.empty({super.key}) : tips = '空空如也~';

  @override
  Widget build(BuildContext context) {
    return Container(
        alignment: Alignment.center,
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            Image.asset(
              AppImagePath.search_ic_none,
              width: 80.w,
            ),
            Text(
              tips,
              style: TextStyle(
                  color: const Color.fromRGBO(
                    255,
                    255,
                    255,
                    0.8,
                  ),
                  fontSize: 12.w),
            )
          ],
        ));
  }
}
