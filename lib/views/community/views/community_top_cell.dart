import 'package:f69_app/components/circle_image.dart';
import 'package:f69_app/http/api/api.dart';
import 'package:f69_app/model/community/community_model.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../generate/app_image_path.dart';

class CommunityTopCell extends StatefulWidget {
  const CommunityTopCell({
    super.key,
    required this.data,
  });

  final CommunityModel data;

  @override
  State createState() => _CommunityTopCellState();
}

class _CommunityTopCellState extends State<CommunityTopCell> {
  Future communityAttention(int toUserId, bool isAttention) async {
    final resp = await Api.communityAttention(
      toUserId: toUserId,
      isAttention: isAttention,
    );
    if (resp) {
      setState(() {
        widget.data.isAttention = !isAttention;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: <Widget>[
            CircleImage.network(
              widget.data.logo ?? '',
              size: 45.w,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Text(
                      widget.data.nickName ?? '',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 14.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Text(
                  '${widget.data.bu ?? 0}粉丝',
                  style: TextStyle(
                    color: COLOR.white60,
                    fontSize: 11.w,
                  ),
                ),
              ],
            ).marginOnly(left: 5.w),
          ],
        ),
        Container(
          width: 54.w,
          height: 26.w,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                widget.data.isAttention == true
                    ? AppImagePath.community_community_attention_selected
                    : AppImagePath.community_community_attention_default,
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: Center(
            child: Text(
              widget.data.isAttention == true ? '已关注' : '关注',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 12.w,
              ),
            ),
          ),
        ).onOpaqueTap(() {
          communityAttention(
              widget.data.userId ?? 0, widget.data.isAttention ?? false);
        }),
      ],
    );
  }
}
