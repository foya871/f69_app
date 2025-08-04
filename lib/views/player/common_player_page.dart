/*
 * @Author: wangdazhuang
 * @Date: 2024-08-29 19:08:07
 * @LastEditTime: 2025-03-08 11:26:11
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/views/player/common_player_page.dart
 */

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video.dart';
import '../../utils/color.dart';
import 'controllers/common_video_play_controller.dart';
import 'views/av_player_loading.dart';
import 'views/media_kit_custom_controls.dart' as custom;

class CommonPlayerPage extends GetView<CommonVideoPlayerController> {
  const CommonPlayerPage({super.key});

  ///web上推出全屏后的自动播放
  void _autoplay() {
    Timer.periodic(
      const Duration(milliseconds: 1000),
      (timer) {
        controller.player?.play();
        timer.cancel();
      },
    );
  }

  _buildPlayer() {
    final context = Get.context!;
    final videoH = Get.height;
    const themColor = COLOR.aiPrimary;
    final playerVC = controller.playerVC!;
    const themeData = MaterialVideoControlsThemeData(
      seekBarPositionColor: themColor,
      seekBarThumbColor: themColor,
      seekBarAlignment: Alignment.center,
    );
    final controls = MaterialVideoControlsTheme(
      normal: themeData,
      fullscreen: themeData,
      child: custom.MediaKitCustomControls(
        buildContext: context,
        viewSize: Size(Get.width, videoH),
        texturePos: Rect.fromLTWH(0, 0, Get.width, videoH),
      ),
    );
    return Video(
      key: const Key('c-video-player'),
      controller: playerVC,
      filterQuality: FilterQuality.none,
      controls: (__) => controls,
      onEnterFullscreen: () async {
        _autoplay();
      },
      onExitFullscreen: () async {
        _autoplay();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: controller.obx((_) {
          if (!controller.playerInitialized.value ||
              controller.playerVC == null) {
            return const AvPlayerLoading();
          }
          return Center(
            child: SizedBox(
              height: Get.height,
              child: _buildPlayer(),
            ),
          );
        }, onLoading: const AvPlayerLoading()),
      ),
    );
  }
}
