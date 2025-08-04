import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/views/mine/frontpage/controller/announcement_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../assets/styles.dart';
import '../../../routes/routes.dart';
import '../../../utils/color.dart';

class MineMessagePage extends StatelessWidget {
  const MineMessagePage({super.key});

  @override
  Widget build(BuildContext context) {
    final bgColor = Styles.color.bgColor;

    void onClick(int index) {
      switch (index) {
        case 1:
          Navigator.pop(context);
          break;
        case 2:
          Get.toNamed(Routes.annews);
          break;
      }
    }

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        leading: IconButton(
          iconSize: 20.w,
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
          ),
          onPressed: () => onClick(1),
        ),
        title: Text("消息",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 17.sp,
              fontWeight: FontWeight.w500,
            )),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(color: COLOR.hexColor("#4d393549"))),
            ),
          ),
        ),
      ),
      body: InkWell(
        onTap: () => onClick(2),
        child: GetBuilder<AnnouncementController>(
          init: AnnouncementController(),
          builder: (controller) {
            return _buildContent(controller);
          },
        ),
      ),
    );
  }

  Widget _buildContent(AnnouncementController controller) {
    return Container(
      padding: EdgeInsets.only(left: 14.w, right: 14.w, top: 20.w),
      width: double.maxFinite,
      child: SizedBox(
        width: double.maxFinite,
        height: 50.w,
        child: Flex(
          direction: Axis.horizontal,
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: Flex(
                direction: Axis.horizontal,
                children: [
                  Image.asset(
                    AppImagePath.mine_img_mine_message_tips,
                    width: 49.w,
                    height: 49.w,
                  ),
                  Padding(padding: EdgeInsets.only(left: 10.w)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        controller.annnews.isNotEmpty
                            ? controller.annnews[0].name
                            : "官方公告",
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.white,
                        ),
                      ),
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: 200.w,
                        ),
                        child: Text(
                          controller.annnews.isNotEmpty
                              ? controller.annnews[0].content
                              : "暂无公告",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                            color: COLOR.hexColor('#a1a2a7'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  controller.annnews.isNotEmpty ? controller.dateTime : "",
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: COLOR.hexColor('#a1a2a7'),
                  ),
                ),
                Padding(padding: EdgeInsets.only(top: 7.w)),
                Container(
                  width: 16.w,
                  height: 16.w,
                  decoration: BoxDecoration(
                    color: COLOR.hexColor('#eb29c6'),
                    shape: BoxShape.circle,
                  ),
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      "${controller.total}",
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
