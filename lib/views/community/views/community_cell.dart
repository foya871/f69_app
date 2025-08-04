import 'package:f69_app/model/community/community_model.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/community/views/community_bottom_cell.dart';
import 'package:f69_app/views/community/views/community_picture_cell.dart';
import 'package:f69_app/views/community/views/community_top_cell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CommunityCell extends StatelessWidget {
  const CommunityCell({
    super.key,
    required this.data,
  });

  final CommunityModel data;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        CommunityTopCell(
          data: data,
        ),
        Text(
          data.title ?? '',
          style: TextStyle(
            color: COLOR.white60,
            fontSize: 13.w,
          ),
        ).marginOnly(top: 10.w),
        CommunityPictureCell(
          data: data,
          width: 110,
          height: 112,
        ).marginOnly(top: 10.w),
        CommunityBottomCell(
          data: data,
        ).marginOnly(top: 10.w),
        Divider(height: 2.w, color: COLOR.color_1c182d)
            .marginOnly(top: 10.w, bottom: 10.w),
      ],
    ).marginOnly(left: 10.w, right: 10.w).onOpaqueTap(() {
      Get.toCommunityDetail(dynamicId: data.dynamicId ?? 0);
    });
  }
}
