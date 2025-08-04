import 'package:f69_app/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../services/user_service.dart';
import '../../../utils/color.dart';

///  会员中心和金币充值入口
class GradienButton extends StatelessWidget {
  final String textTitle;
  final String textContent;
  final String colorOne;
  final String colorTwo;
  final String imgSource;
  final int type;
  final UserService service;

  const GradienButton(
      {super.key,
      required this.textTitle,
      required this.textContent,
      required this.colorOne,
      required this.colorTwo,
      required this.imgSource,
      required this.type,
      required this.service});

  @override
  Widget build(BuildContext context) {
    void onVipClick() {
      if (type == 1) {
        if (service.user.loginStatus == 2) {
          Get.toNamed(Routes.loginregist);
          return;
        }
        Get.toVip();
      } else {
        if (service.user.loginStatus == 2) {
          Get.toNamed(Routes.loginregist);
          return;
        }
        Get.toWallet();
      }
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [COLOR.hexColor(colorOne), COLOR.hexColor(colorTwo)],
        ),
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: GestureDetector(
        onTap: () => onVipClick(),
        child: Flex(
          direction: Axis.horizontal,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 166.w,
              height: 64.w,
              child: Flex(
                direction: Axis.horizontal,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const SizedBox(width: 9.0),
                  Expanded(
                    flex: 1,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          textTitle,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          textContent,
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Image.asset(
                    imgSource,
                    width: 46.w,
                    height: 22.w,
                  ),
                  const SizedBox(width: 9.0),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
