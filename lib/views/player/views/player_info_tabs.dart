/*
 * @Author: wangdazhuang
 * @Date: 2024-08-21 09:46:01
 * @LastEditTime: 2025-07-02 09:18:57
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/views/player/views/player_info_tabs.dart
 */
import 'package:f69_app/views/player/views/comment_list.dart';
import 'package:f69_app/views/player/views/player_actress.dart';
import 'package:f69_app/views/player/views/player_related_videos.dart';
import 'package:f69_app/views/player/controllers/video_play_controller.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlayerInfoTabsWidget extends StatelessWidget {
  final VideoPlayController vc;
  const PlayerInfoTabsWidget({super.key, required this.vc});

  @override
  Widget build(BuildContext context) {
    // final videoH = 9 / 16 * Get.width;
    final titles = ["视频", "简介", "评价"];
    final tabsss = titles
        .map(
          (e) => Tab(
            text: e,
          ),
        )
        .toList();
    return Expanded(
      child: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 340.w,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 60.w),
                    child: TabBar(
                      tabs: tabsss,
                      indicatorColor: COLOR.hexColor("#eb29c6"),
                      labelStyle: TextStyle(
                          color: COLOR.hexColor("#eb29c6"),
                          fontSize: 15,
                          fontWeight: FontWeight.bold),
                      unselectedLabelStyle:
                          const TextStyle(color: Colors.white, fontSize: 15),
                      indicatorPadding: const EdgeInsets.only(bottom: 3),
                      dividerColor: COLOR.hexColor("#1c182d"),
                    ),
                  ),
                )
              ],
            ),
            Expanded(
              child: TabBarView(
                children: titles
                    .map(
                      (_) => Container(
                        child: _ == "视频"
                            ? PlayerRelatedVideosWidget(
                                vc: vc,
                              )
                            : _ == "简介"
                                ? PlayerActressWidget(vc: vc)
                                : PlayerCommentsWidget(
                                    videoId: vc.currentVideo.videoId ?? 0),
                      ),
                    )
                    .toList(),
              ),
            )
          ],
        ),
      ),
    );
  }
}
