import 'package:f69_app/components/image_upload/image_upload.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/views/resource/resource_release_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ResourceReleaseImageView extends StatelessWidget {
  final ResourceReleaseController controller;

  const ResourceReleaseImageView({
    super.key,
    required this.controller,
  });

  void success(List<String> images) {
    controller.addImages(images);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              '上传图片',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '（最多上传9张，每张最大1M，默认第一张为封面）',
              style: TextStyle(
                color: const Color.fromRGBO(255, 255, 255, 0.6),
                fontSize: 11.w,
              ),
            ),
          ],
        ).marginOnly(top: 20.w),
        ImageUpload(
          success: (v) {
            success(v);
          },
        ).marginOnly(top: 12.w),
      ],
    ).marginOnly(top: 10.w, left: 10.w, right: 10.w);
  }
}
