import 'package:f69_app/components/video_upload/video_upload.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/views/resource/resource_release_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ResourceReleaseVideoView extends StatelessWidget {
  const ResourceReleaseVideoView({
    super.key,
    required this.controller,
  });

  final ResourceReleaseController controller;

  void success(Map map) {
    controller.addVideo(map);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: <Widget>[
            Text(
              '上传视频',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '（最大100M）',
              style: TextStyle(
                color: const Color.fromRGBO(255, 255, 255, 0.6),
                fontSize: 11.w,
              ),
            ),
          ],
        ).marginOnly(bottom: 10.w),
        VideoUpload(
          success: (v) {
            success(v);
          },
        ),
      ],
    ).marginOnly(top: 10.w, left: 10.w, right: 10.w);
  }
}
