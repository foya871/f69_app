/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-21 21:11:42
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-08-28 21:35:03
 * @FilePath: /f69_app/lib/src/components/producer_cell/producer_cell.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/components/producer_cell/subscribe.dart';
import 'package:f69_app/model/blogger/blogger_models.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../routes/routes.dart';

class ProducerCell extends StatelessWidget {
  final BloggerModel blogger;
  const ProducerCell({super.key, required this.blogger});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (blogger.userId == 0) {
          return;
        }
        Get.toPersoMain(userId: blogger.userId);
      },
      child: Flex(
        direction: Axis.horizontal,
        children: [
          Container(
            width: 54.w,
            height: 54.w,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.w), color: Colors.white),
            clipBehavior: Clip.hardEdge,
            margin: EdgeInsets.only(right: 8.w),
            child: ImageView(src: blogger.logo),
          ),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Text(
                    blogger.nickName,
                    style: TextStyle(color: Colors.white, fontSize: 13.w),
                  ),
                  blogger.area.isEmpty
                      ? const SizedBox(
                          width: 0,
                        )
                      : Container(
                          margin: EdgeInsets.only(left: 3.w),
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          decoration: BoxDecoration(
                              color: const Color.fromRGBO(255, 255, 255, 0.2),
                              borderRadius: BorderRadius.circular(8.w)),
                          child: Text(
                            blogger.area,
                            style: TextStyle(
                                color: const Color.fromRGBO(255, 255, 255, 0.8),
                                fontSize: 11.w),
                          ),
                        )
                ],
              ),
              Padding(padding: EdgeInsets.only(top: 5.w)),
              Text(
                '粉丝: ${blogger.bu}  视频: ${blogger.workNum}  播放: ${blogger.playNum}',
                style: TextStyle(
                  color: COLOR.hexColor('#999'),
                ),
              )
            ],
          )),
          Subscribe(
            userId: blogger.userId,
            isAttention: blogger.isAttention,
          )
        ],
      ),
    );
  }
}
