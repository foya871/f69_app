import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/ad_jump.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../services/user_service.dart';
import '../../../utils/color.dart';

class MineNavigation extends StatelessWidget {
  final UserService service;

  const MineNavigation(this.service, {super.key});

  @override
  Widget build(BuildContext context) {
    void onCLick(int index) {
      switch (index) {
        case 1: //消息通知
          Get.toNamed(Routes.minemessagepage);
          break;
        case 2: //签到有奖
          // Get.toNamed(Routes.siginin);
          break;
        case 3: //我的关注
          if (service.user.loginStatus == 2) {
            Get.toNamed(Routes.loginregist);
            return;
          }
          Get.toNamed(Routes.attention);
          break;
        case 4: //在线客服
          kOnLineService();
          break;
      }
    }

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: COLOR.hexColor('#1c182d'),
        borderRadius: BorderRadius.circular(6.0),
      ),
      width: double.maxFinite,
      height: 94.w,
      child: Flex(
        direction: Axis.horizontal,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: InkWell(
              onTap: () => onCLick(1),
              child: _buildImgText(AppImagePath.mine_img_mine_message, "消息通知"),
            ),
          ),
          // !GetPlatform.isWeb
          //     ? Expanded(
          //         child: InkWell(
          //           onTap: () => onCLick(2),
          //           child: _buildImgText(
          //               AppImagePath.mine_img_mine_navigation_signin, "签到有奖"),
          //         ),
          //       )
          //     : const SizedBox(height: 0),
          Expanded(
            child: InkWell(
              onTap: () => onCLick(3),
              child: _buildImgText(AppImagePath.mine_img_mine_follow, "我的关注"),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () => onCLick(4),
              child: _buildImgText(AppImagePath.mine_img_mine_online, "在线客服"),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImgText(String imgSource, String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          imgSource,
          width: 42.w,
          height: 42.w,
        ),
        const Padding(padding: EdgeInsets.only(top: 6)),
        Text(
          title,
          style: TextStyle(
            fontSize: 13.sp,
            color: COLOR.hexColor('#ccffffff'),
          ),
        ),
      ],
    );
  }
}
