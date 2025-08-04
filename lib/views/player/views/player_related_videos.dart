/*
 * @Author: wangdazhuang
 * @Date: 2024-08-21 10:02:47
 * @LastEditTime: 2025-03-08 10:39:43
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/views/player/views/player_related_videos.dart
 */

import 'package:f69_app/components/grid_view/heighted_grid_view.dart';
import 'package:f69_app/components/short_widget/video_base_cell.dart';
import 'package:f69_app/views/player/views/player_common_info.dart';
import 'package:f69_app/views/player/controllers/video_play_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlayerRelatedVideosWidget extends StatelessWidget {
  final VideoPlayController vc;
  const PlayerRelatedVideosWidget({super.key, required this.vc});

  _buildTitle() {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(10.w, 0, 10.w, 0),
      sliver: SliverToBoxAdapter(
        child: Text(
          "猜你喜欢",
          style: TextStyle(
              color: Colors.white,
              fontSize: 16.sp,
              fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  _buildGuessLikes() {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(10.w, 10.w, 10.w, 10.w),
      sliver: HeightedGridView.sliver(
        crossAxisCount: 2,
        itemCount: vc.relatedItems.length,
        itemBuilder: (_, index) {
          return VideoBaseCell(
            video: vc.relatedItems[index],
            width: 167.w,
            imageHeight: 96.w,
            tap: () {
              final v = vc.relatedItems[index];
              vc.fetchVideoById(v.videoId ?? 0);
            },
          );
        },
        rowSepratorBuilder: (context, index) => SizedBox(height: 4.w),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        PlayerCommonInfoWidget(vc: vc),
        _buildTitle(),
        _buildGuessLikes(),
      ],
    );
  }
}
