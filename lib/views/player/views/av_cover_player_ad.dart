/*
 * @Author: wangdazhuang
 * @Date: 2024-12-03 09:12:34
 * @LastEditTime: 2025-03-08 11:03:19
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/views/player/views/av_cover_player_ad.dart
 */
import 'package:f69_app/assets/styles.dart';
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/components/easy_button.dart';
import 'package:f69_app/services/user_service.dart';
import 'package:f69_app/utils/ad_jump.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/player/controllers/video_play_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../routes/routes.dart';

class AvCoverPlayerAd extends StatelessWidget {
  final VideoPlayController vc;
  const AvCoverPlayerAd({super.key, required this.vc});

  _buildAd() {
    return Container(
      width: double.infinity,
      height: Get.height * 9 / 16.0,
      color: Colors.black,
      child: ImageView(
        src: vc.coverAd.adImage ?? '',
        fit: BoxFit.fill,
        width: double.infinity,
        height: Get.height * 9 / 16.0,
        clipWidth: null,
      ),
    ).onOpaqueTap(() {
      final ad = vc.coverAd;
      kAdjump(ad, ad.adId ?? 0);
    });
  }

  _buidJumpBtn() {
    final txt = 'VIP跳过${vc.coverAdCount.value}S';
    return Positioned(
      right: 12.w,
      bottom: 14.w,
      child: EasyButton.child(
        Text(
          txt,
          style: kTextStyle(COLOR.white, fontsize: 14.w),
        ).paddingHorizontal(10.w),
        height: 32.w,
        borderRadius: BorderRadius.circular(16.w),
        backgroundColor: const Color.fromRGBO(0, 0, 0, 0.7),
        onTap: () {
          final isVip = Get.find<UserService>().isVIP;
          if (isVip) {
            ///
            vc.coverTimer?.cancel();
            vc.coverAdCount.value = 0;
            vc.update();
          } else {
            ///
            Get.toVip();
          }
        },
      ),
    );
  }

  _buildBack() {
    return Positioned(
      left: 12.w,
      top: 15.w,
      child: Icon(
        Icons.arrow_back,
        color: Colors.white,
        size: 22.w,
      ).onOpaqueTap(Get.back),
    );
  }

  bool get _isVip => (Get.find<UserService>().user.vipType ?? 0) > 0;
  @override
  Widget build(BuildContext context) {
    if (_isVip) return const SizedBox.shrink();
    if (vc.coverAdCount.value == 0) return const SizedBox.shrink();
    return Positioned.fill(
      child: Stack(
        children: [
          _buildAd(),
          _buidJumpBtn(),
          _buildBack(),
        ],
      ),
    );
  }
}
