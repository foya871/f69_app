/*
 * @Author: wangdazhuang
 * @Date: 2024-08-21 19:10:31
 * @LastEditTime: 2025-03-08 10:38:12
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/views/player/views/player_permission.dart
 */
import 'package:f69_app/assets/styles.dart';
import 'package:f69_app/components/easy_button.dart';
import 'package:f69_app/services/user_service.dart';
import 'package:f69_app/views/player/controllers/video_play_controller.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../routes/routes.dart';
import '../../../utils/enum.dart';

class PlayerPermissionWidget extends StatelessWidget {
  final VideoPlayController vc;
  const PlayerPermissionWidget({super.key, required this.vc});

  _buildTitle() {
    return Text(
      vc.currentVideo.reasonType! == VideoReasonTypeValueEnum.NeedPay
          ? '本片为金币视频，金币购买后才可以观看'
          : "本片为VIP视频，需开通VIP才可观看",
      style: kTextStyle(Colors.white, fontsize: 16, weight: FontWeight.w600),
    );
  }

  _buildDesc() {
    return Text(
      "一次购买，永久收藏",
      style: kTextStyle(Colors.white, fontsize: 15),
    );
  }

  _buildBtns() {
    return SizedBox(
      width: 230,
      height: 36,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          EasyButton(
            "立即试看",
            borderColor: Colors.white,
            borderWidth: 1.0,
            borderRadius: BorderRadius.circular(18),
            height: 36,
            width: 104,
            textStyle:
                kTextStyle(Colors.white, fontsize: 14, weight: FontWeight.w500),
            onTap: () {
              vc.setPermission(false);
            },
          ),
          EasyButton(
            vc.currentVideo.reasonType! == VideoReasonTypeValueEnum.NeedPay
                ? "¥${vc.currentVideo.price!}金币购买"
                : "立即开通",
            backgroundColor: COLOR.hexColor("#eb29c6"),
            borderRadius: BorderRadius.circular(18),
            height: 36,
            width: 104,
            textStyle:
                kTextStyle(Colors.white, fontsize: 14, weight: FontWeight.w500),
            onTap: () async {
              bool needBuy = vc.currentVideo.reasonType! ==
                  VideoReasonTypeValueEnum.NeedPay;
              if (Get.find<UserService>().user.loginStatus! == 2) {
                //先登录
                Get.toNamed(Routes.loginregist);
                return;
              }
              if (needBuy) {
                await vc.buyAction();
              } else {
                Get.toVip();
              }
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!vc.showePermissionUI) return const SizedBox(height: 0);
    return Positioned.fill(
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              color: const Color.fromRGBO(0, 0, 0, 0.6),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildTitle(),
                  SizedBox(height: 5.w),
                  _buildDesc(),
                  SizedBox(height: 18.w),
                  _buildBtns(),
                ],
              ),
            ),
          ),
          Positioned(
            left: 10.w,
            top: 10.w,
            width: 22.w,
            height: 22.w,
            child: GestureDetector(
              onTap: () {
                if (Get.width > Get.height) {
                  SystemChrome.setPreferredOrientations([
                    DeviceOrientation.portraitUp,
                  ]);
                } else {
                  Navigator.pop(context);
                }
              },
              child: const Icon(
                Icons.arrow_back,
                size: 22,
                color: Colors.white,
              ),
            ),
          )
        ],
      ),
    );
  }
}
