/*
 * @Author: wangdazhuang
 * @Date: 2024-12-03 09:28:04
 * @LastEditTime: 2025-07-02 10:34:12
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/views/player/views/av_player_loading.dart
 */
import 'package:f69_app/generate/app_image_path.dart';
import 'package:flutter/material.dart';

class AvPlayerLoading extends StatelessWidget {
  final double? width;
  final double? height;
  const AvPlayerLoading({super.key, this.width, this.height});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        width: width ?? 90,
        height: height ?? 90,
        AppImagePath.player_loading,
      ),
    );
  }
}
