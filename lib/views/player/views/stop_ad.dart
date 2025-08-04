/*
 * @Author: wangdazhuang
 * @Date: 2024-12-03 09:12:34
 * @LastEditTime: 2025-03-08 11:16:33
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/views/player/views/stop_ad.dart
 */
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/utils/ad_jump.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/player/controllers/video_play_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StopAd extends StatelessWidget {
  final VideoPlayController vc;
  const StopAd({super.key, required this.vc});

  _buildAd() {
    return SizedBox(
      width: 230.w,
      height: 135.w,
      child: ImageView(
        src: vc.stopAd?.adImage ?? '',
        fit: BoxFit.fill,
        clipWidth: null,
      ),
    ).onOpaqueTap(() {
      final ad = vc.stopAd!;
      kAdjump(ad, ad.adId ?? 0);
    });
  }

  _buldClose() {
    return Icon(
      Icons.cancel_outlined,
      color: Colors.white,
      size: 25.w,
    ).onTap(() {
      vc.showPauseAd(false);
    }).marginLeft(12.w);
  }

  @override
  Widget build(BuildContext context) {
    if (vc.stopAd == null) return const SizedBox.shrink();
    if (!vc.showStopAd) return const SizedBox.shrink();
    return Positioned.fill(
      child: Container(
        color: Colors.black.withOpacity(0.6),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [_buildAd(), _buldClose()],
        ),
      ),
    );
  }
}
