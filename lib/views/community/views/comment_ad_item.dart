/*
 * @Author: wdz
 * @Date: 2025-07-02 10:00:44
 * @LastEditTime: 2025-07-02 10:15:47
 * @LastEditors: wdz
 * @Description: 15
 * @FilePath: /f69_app/lib/views/community/views/comment_ad_item.dart
 */
import 'package:f69_app/utils/ad_jump.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../components/circle_image.dart';
import '../../../model/advertisements/ad_resp_model.dart';
import '../../../utils/color.dart';

class CommentAdItem extends StatelessWidget {
  final AdvertisementInfos ad;
  const CommentAdItem(this.ad, {super.key});

  Widget _buildPotrait() => CircleImage.network(ad.adImage ?? '', size: 36.w);

  Widget _buildName() => Text(
        ad.adName ?? '',
        style: TextStyle(
            color: COLOR.themeSelectedColor,
            fontSize: 14.w,
            fontWeight: FontWeight.w500),
      );

  Widget _buildContent() => Text(
        ad.desc ?? '',
        style: TextStyle(
            color: COLOR.themeSelectedColor,
            fontSize: 14.w,
            fontWeight: FontWeight.w500),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          spacing: 8.w,
          children: [
            _buildPotrait(),
            _buildName(),
          ],
        ),
        _buildContent().marginLeft(44.w)
      ],
    ).onOpaqueTap(() => kAdInfoJump(ad));
  }
}
