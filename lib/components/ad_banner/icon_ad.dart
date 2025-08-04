/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-12-26 10:21:49
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-26 10:34:51
 * @FilePath: /f69_app/lib/src/components/ad_banner/icon_ad.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/utils/ad_jump.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/utils/initAdvertisementInfo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IconAd extends StatelessWidget {
  final String adress;

  const IconAd({super.key, required this.adress});

  @override
  Widget build(BuildContext context) {
    final ads = initSequenceAdvertisementInfo(adress);
    return Wrap(
      spacing: 10.w,
      runSpacing: 10.w,
      children: ads.map((v) {
        return Column(
          children: [
            SizedBox(
              width: 60.w,
              height: 60.w,
              child: ImageView(src: v.adImage ?? ''),
            ),
            SizedBox(
              height: 6.w,
            ),
            SizedBox(
              width: 60.w,
              child: Text(
                '${v.adName}',
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: TextStyle(color: Colors.white, fontSize: 13.w),
              ),
            )
          ],
        ).onOpaqueTap(() {
          kAdjump(v, v.adId, 1);
        });
      }).toList(),
    );
  }
}
