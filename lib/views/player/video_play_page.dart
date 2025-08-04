/*
 * @Author: wangdazhuang
 * @Date: 2024-08-19 11:55:58
 * @LastEditTime: 2025-07-03 13:53:33
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/views/player/video_play_page.dart
 */
import 'dart:async';

import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/utils/ad_jump.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/player/views/av_player_loading.dart';
import 'package:f69_app/views/player/views/player_info_tabs.dart';
import 'package:f69_app/views/player/views/player_permission.dart';
import 'package:f69_app/views/player/views/stop_ad.dart';
import 'package:f69_app/views/player/controllers/video_play_controller.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../../assets/styles.dart';
import 'views/av_cover_player_ad.dart';
import 'views/media_kit_custom_controls.dart' as custom;

class VideoPlayPage extends StatelessWidget {
  const VideoPlayPage({super.key});

  Widget _buildPlayer(VideoPlayController _, BuildContext context) {
    final unInitialized = !_.playerInitialized || _.player == null;
    if (unInitialized) return const AvPlayerLoading();
    final videoH = VideoPlayController.videoH;
    const themColor = COLOR.aiPrimary;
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
        asp: _.videoAsp,
      ),
    );
    return Positioned.fill(
      child: Video(
        key: Key('${_.currentVideo.videoId ?? 0}'),
        controller: _.playerVC!,
        filterQuality: FilterQuality.none,
        controls: (__) => controls,
        onEnterFullscreen: () async {
          _autoPlay(_);
        },
        onExitFullscreen: () async {
          _autoPlay(_);
        },
      ),
    );
  }

  Widget _buildPlayAdMark(VideoPlayController _) {
    final hasAd = _.playerInitialized &&
        _.markAd.adImage != null &&
        _.markAd.adImage!.isNotEmpty &&
        _.markAdCount.value > 0;
    final size = Size(30.w, 30.w);
    final adSize = Size(160.w, 32.w);
    return Visibility(
      visible: hasAd,
      child: Positioned(
        left: 12.w,
        bottom: kIsWeb ? 10.w : 35.w,
        width: adSize.width + size.height / 2,
        height: adSize.height + size.height / 2,
        child: Stack(
          children: [
            Positioned(
              bottom: 0,
              left: 0,
              child: ImageView(
                src: _.markAd.adImage ?? '',
                fit: BoxFit.fill,
                width: adSize.width,
                height: adSize.height,
              ),
            ),
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                width: size.width,
                height: size.height,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: const Color.fromRGBO(0, 0, 0, 0.6),
                    borderRadius: BorderRadius.circular(size.height / 2.0)),
                child: Text(
                  '${_.markAdCount.value}',
                  style: kTextStyle(Colors.white, fontsize: 12.w),
                ),
              ),
            ),
          ],
        ).onTap(() {
          kAdjump(_.markAd, _.markAd.adId ?? 0);
        }),
      ),
    );
  }

  ///播放器
  Widget _buildTopBox(VideoPlayController _, BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: VideoPlayController.videoH,
      child: Stack(
        children: [
          /// 播放器
          _buildPlayer(_, context),
          //权限层
          PlayerPermissionWidget(vc: _),
          //左下角广告
          _buildPlayAdMark(_),
          //暂停广告
          StopAd(vc: _),
          //覆盖广告
          AvCoverPlayerAd(vc: _),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<VideoPlayController>();
    return VisibilityDetector(
      key: const Key('video-player-key'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction == 0) {
          ///页面消失了
          if (Get.isPrepared<VideoPlayController>() ||
              Get.isRegistered<VideoPlayController>()) {
            ///控制器已经初始化了
          }
        }
      },
      child: SafeArea(
        bottom: false,
        top: true,
        child: Scaffold(
          backgroundColor: COLOR.hexColor("#110e1f"),
          body: GetBuilder<VideoPlayController>(
            init: _,
            id: VideoPlayController.playerControllerIdentifier,
            autoRemove: false,
            builder: (xxx) {
              return Column(
                children: [
                  _buildTopBox(_, context),
                  PlayerInfoTabsWidget(vc: _),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  ///web下全屏后自动播放
  void _autoPlay(VideoPlayController _) {
    Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        _.player?.play();
        timer.cancel();
      },
    );
  }
}
