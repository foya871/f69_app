/*
 * @Author: wangdazhuang
 * @Date: 2024-08-21 19:10:31
 * @LastEditTime: 2024-09-21 14:20:59
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/views/player/views/player_actress.dart
 */
import 'package:f69_app/components/producer_cell/producer_cell.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/player/views/player_common_info.dart';
import 'package:f69_app/views/player/controllers/video_play_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlayerActressWidget extends StatelessWidget {
  final VideoPlayController vc;

  const PlayerActressWidget({super.key, required this.vc});

  _buildTitlte() {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(10.w, 0, 10.w, 0),
      sliver: SliverToBoxAdapter(
        child: Text(
          "出品方",
          style: TextStyle(
              color: Colors.white,
              fontSize: 16.sp,
              fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  _buildActressList() {
    return vc.bloggerModel.userId == 0 || vc.bloggerModel.userId == 0
        ? const SizedBox(
            height: 0,
          ).sliver
        : SliverPadding(
            padding: EdgeInsets.fromLTRB(10.w, 10.w, 10.w, 0),
            sliver: SliverList.builder(
              itemCount: 1,
              itemBuilder: (context, index) {
                return ProducerCell(blogger: vc.bloggerModel);
              },
            ),
          );
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        PlayerCommonInfoWidget(
          vc: vc,
        ),
        _buildTitlte(),
        _buildActressList(),
      ],
    );
  }
}
