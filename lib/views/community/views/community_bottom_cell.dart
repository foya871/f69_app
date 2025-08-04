import 'package:f69_app/http/api/api.dart';
import 'package:f69_app/model/community/community_model.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/community/views/community_reward_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../generate/app_image_path.dart';

class CommunityBottomCell extends StatefulWidget {
  const CommunityBottomCell({
    super.key,
    required this.data,
    this.isDetail = false,
  });

  final CommunityModel data;
  final bool? isDetail;

  @override
  State createState() => _CommunityBottomCellState();
}

class _CommunityBottomCellState extends State<CommunityBottomCell> {
  late List<String> topics = [];

  void setTopics() {
    topics = widget.data.topics ?? [];

    if (topics.length > 2) {
      topics = topics.sublist(0, 2);
    }
    for (int i = 0; i < topics.length; i++) {
      // String topic =
      //     topics[i].length > 4 ? topics[i].substring(0, 4) : topics[i];
      String topic = topics[i];
      topics[i] = topic;
    }
  }

  Future communityPraise(int dynamicId, bool isLike) async {
    final result = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: isLike,
    );
    if (result) {
      setState(() {
        if (isLike == true) {
          widget.data.fakeLikes = (widget.data.fakeLikes! - 1);
        } else {
          widget.data.fakeLikes = (widget.data.fakeLikes! + 1);
        }
        widget.data.isLike = !isLike;
      });
    }
  }

  Future rewardDialog() {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return SingleChildScrollView(
          child: CommunityRewardDialog(
            dynamicId: widget.data.dynamicId ?? 0,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    setTopics();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: <Widget>[
            Row(
              children: <Widget>[
                Image.asset(
                  AppImagePath.community_community_watch,
                  width: 20.w,
                  height: 20.w,
                ),
                Text(
                  '${widget.data.fakeWatchTimes ?? 0}',
                  style: TextStyle(
                    color: COLOR.white60,
                    fontSize: 11.w,
                  ),
                ).marginOnly(left: 3.w),
              ],
            ),
            Row(
              children: <Widget>[
                Image.asset(
                  widget.data.isLike == true
                      ? AppImagePath.community_community_praise_selected
                      : AppImagePath.community_community_praise_unselected,
                  width: 20.w,
                  height: 20.w,
                ),
                Text(
                  '${widget.data.fakeLikes ?? 0}',
                  style: TextStyle(
                    color: COLOR.white60,
                    fontSize: 11.sp,
                  ),
                ).marginOnly(left: 3.w),
              ],
            ).marginOnly(left: 20.w).onOpaqueTap(() {
              communityPraise(
                  widget.data.dynamicId ?? 0, widget.data.isLike ?? false);
            }),
            Row(
              children: <Widget>[
                Image.asset(
                  AppImagePath.community_community_comment,
                  width: 20.w,
                  height: 20.w,
                ),
                Text(
                  '${widget.data.commentNum ?? 0}',
                  style: TextStyle(
                    color: COLOR.white60,
                    fontSize: 11.w,
                  ),
                ).marginOnly(left: 3.w),
              ],
            ).marginOnly(left: 20.w),
            if (widget.isDetail != true)
              Row(
                children: <Widget>[
                  Image.asset(
                    AppImagePath.community_comment_reward,
                    width: 20.w,
                    height: 20.w,
                  ),
                  Text(
                    '打赏',
                    style: TextStyle(
                      color: COLOR.white60,
                      fontSize: 11.w,
                    ),
                  ).marginOnly(left: 3.w),
                ],
              ).marginOnly(left: 20.w).onOpaqueTap(() {
                rewardDialog();
              }),
          ],
        ),
        Wrap(
          spacing: 5.w,
          children: topics.asMap().entries.map((e) {
            return Text(
              '#${e.value}',
              style: TextStyle(
                color: COLOR.color_eb29c6,
                fontSize: 12.w,
              ),
            ).onOpaqueTap(() {
              Get.toTopicDetail(
                name: e.value,
              );
            });
          }).toList(),
        ),
      ],
    );
  }
}
