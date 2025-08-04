import 'package:f69_app/components/announcement/announcement.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/mine/frontpage/controller/daily_signin_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../generate/app_image_path.dart';

class DailySignInPage extends GetView<DailySigninPageController> {
  const DailySignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: COLOR.hexColor("#110e1f"),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        title: Text("签到",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 17.w,
              fontWeight: FontWeight.w600,
            )),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: _bodyViews(),
    );
  }

  _bodyViews() {
    return Stack(
      children: [
        Image.asset(AppImagePath.mine_img_dailysignin_bg, height: 280.w),
        Positioned(
          right: 10.w,
          top: 110.w,
          child: Image.asset(AppImagePath.mine_img_signin_box_bg,
              width: 120.w, height: 120.w),
        ),
        Container(
          padding: EdgeInsets.only(top: 100.w, left: 10.w, right: 10.w),
          child: Column(
            children: [
              Flex(
                direction: Axis.horizontal,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flex(
                          direction: Axis.horizontal,
                          children: [
                            Image.asset(AppImagePath.mine_img_signin_gold,
                                width: 37.w, height: 37.w),
                            SizedBox(width: 3.w),
                            Obx(
                              () => Text("${controller.gold.value}",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 30.w,
                                      fontWeight: FontWeight.w600)),
                            ),
                          ],
                        ),
                        SizedBox(height: 20.w),
                        Text("金币商城 >",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15.w,
                                    fontWeight: FontWeight.w600))
                            .onTap(() => controller.jumpRecharge()),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30.w),
              Container(
                width: double.infinity,
                height: 330.w,
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 22.w),
                decoration: BoxDecoration(
                  color: COLOR.hexColor("#1c182d"),
                  borderRadius: BorderRadius.circular(16.w),
                ),
                child: Column(
                  children: [
                    Flex(
                      direction: Axis.horizontal,
                      children: [
                        Text(
                          '每日签到',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 5.w),
                        Text(
                          '已连续签到 ',
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: Colors.white60,
                          ),
                        ),
                        Obx(
                          () => Text(
                            '${controller.checkDayNo.value}',
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: COLOR.hexColor("#eb29c6"),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Text(
                          ' 天',
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: Colors.white60,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.w),
                    Expanded(
                      child: Obx(
                        () => Wrap(
                          spacing: 5.w,
                          runSpacing: 12.w,
                          alignment: WrapAlignment.start,
                          children:
                              List.generate(controller.titles.length, (index) {
                            return _buildItemView(index);
                          }),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30.w),
              Obx(
                () => Container(
                  margin: EdgeInsets.symmetric(horizontal: 50.w),
                  alignment: Alignment.center,
                  height: 40.w,
                  decoration: BoxDecoration(
                    color: controller.isCheckIn.value == true
                        ? COLOR.hexColor("#1c182d")
                        : COLOR.hexColor("#eb29c6"),
                    borderRadius: BorderRadius.circular(20.w),
                  ),
                  child: Text(
                      controller.isCheckIn.value == true ? "已签到" : "立即签到",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 15.w,
                          fontWeight: FontWeight.w600)),
                ).onTap(() => controller.postCheckIn()),
              ),
            ],
          ),
        ),
      ],
    );
  }

  _buildItemView(int index) {
    String colorImg = controller.us.user.loginStatus == 2
        ? "1affffff"
        : index < controller.checkDayNo.value
            ? "#eb29c6"
            : "#1affffff";
    String colorGoldText = controller.us.user.loginStatus == 2
        ? "#80ffffff"
        : index < controller.checkDayNo.value
            ? "#ffffff"
            : "#80ffffff";
    String imgSource;

    if (controller.us.user.loginStatus == 2) {
      if (index == 4 || index == 6) {
        imgSource = AppImagePath.mine_img_mine_sigin_tips_vip;
      } else {
        imgSource = AppImagePath.mine_img_mine_sigin_tips;
      }
    } else if (index < controller.checkDayNo.value) {
      imgSource = AppImagePath.mine_img_mine_signin_yes;
    } else {
      if (index == 4 || index == 6) {
        imgSource = AppImagePath.mine_img_mine_sigin_tips_vip;
      } else {
        imgSource = AppImagePath.mine_img_mine_sigin_tips;
      }
    }
    return Container(
      width: index == 6 ? 157.w : 76.w,
      height: 112.w,
      alignment: index < 6 ? Alignment.center : null,
      decoration: BoxDecoration(
        color: COLOR.hexColor(colorImg),
        borderRadius: BorderRadius.circular(8.w),
      ),
      child: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "第${index + 1}天",
                style: const TextStyle(
                  fontSize: 12.0,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 5.w),
              Image.asset(
                imgSource,
                width: 30.w,
                height: 30.w,
              ),
              SizedBox(height: 5.w),
              Text(
                controller.titles[index],
                style: TextStyle(
                  fontSize: 12.sp,
                  color: COLOR.hexColor(colorGoldText),
                ),
              ),
            ],
          ),
          Visibility(
            visible: index == 6,
            child: Positioned(
              right: 7.w,
              top: 20.w,
              child: Image.asset(AppImagePath.mine_img_signin_item_box,
                  width: 56.w, height: 56.w),
            ),
          ),
        ],
      ),
    );
  }
}
