/*
 * @Author: wangdazhuang
 * @Date: 2024-09-23 14:09:31
 * @LastEditTime: 2025-01-08 09:14:13
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /f69_app/lib/src/components/short_widget/video_type_banner.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../assets/styles.dart';
import '../../utils/enum.dart';
import '../../utils/extension.dart';

class VideoTypeBanner extends StatelessWidget {
  final VideoTypeEnum videoType;
  final double? price;
  final bool? showFree;
  const VideoTypeBanner(
      {super.key,
      required this.videoType,
      required this.price,
      this.showFree = true});
  @override
  Widget build(BuildContext context) {
    String text = '';
    if (videoType == VideoTypeValueEnum.Pay) {
      if (price != null && price! > 0) {
        text = '${price!.toStringAsShort()}金币';
      }
    } else if (videoType == VideoTypeValueEnum.VIP) {
      text = 'VIP';
    } else if (videoType == VideoTypeValueEnum.Commmon) {
      text = '免费';
    }
    if (text.isEmpty) {
      return const SizedBox.shrink();
    }

    final textStyle = TextStyle(
      fontSize: Styles.fontSize.xs,
      color: Styles.color.whiteText,
    );
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(image: Styles.gradient.videoTypeBgImg),
      child: Text(text, style: textStyle).paddingHorizontal(5.w),
    );
  }
}
