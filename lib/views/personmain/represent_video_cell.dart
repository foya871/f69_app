/*
 * @Author: wangdazhuang
 * @Date: 2024-08-26 11:32:38
 * @LastEditTime: 2024-10-31 17:38:11
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/views/personmain/represent_video_cell.dart
 */
import 'package:f69_app/assets/styles.dart';
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/model/video_base_model.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class RepresentVideoCell extends StatelessWidget {
  final double height;
  final double width;
  final VideoBaseModel model;
  const RepresentVideoCell(
      {super.key,
      required this.height,
      required this.width,
      required this.model});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6.w),
              child: ImageView(
                src: model.cover,
                width: width,
              ),
            ),
          ),
          const SizedBox(
            height: 6,
          ),
          SizedBox(
            width: width,
            child: Text(
              model.title!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.left,
              style: kTextStyle(Colors.white, fontsize: 13),
            ),
          )
        ],
      ),
    ).onTap(() {
      Get.toPlayVideo(videoId: model.videoId!);
    });
  }
}
