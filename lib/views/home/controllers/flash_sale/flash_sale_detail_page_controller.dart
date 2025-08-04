/*
 * @Author: wangdazhuang
 * @Date: 2024-08-28 20:23:22
 * @LastEditTime: 2024-12-03 10:09:26
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/views/home/controllers/flash_sale/flash_sale_detail_page_controller.dart
 */
import 'package:chewie/chewie.dart';
import 'package:f69_app/components/popup/dialog/future_loading_dialog.dart';
import 'package:f69_app/http/api/api.dart';
import 'package:f69_app/http/service/api_code.dart';
import 'package:f69_app/env/environment_service.dart';
import 'package:f69_app/model/flashsale/flash_sale_models.dart';
import 'package:f69_app/popups/confirm_buy_bottom_sheet.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/services/user_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../../../player/views/av_player_loading.dart';
import '../../../player/views/av_web_custom_controls.dart';

class FlashSaleDetailPageController extends GetxController
    with StateMixin<void> {
  static const builderIdVideo = 'video';

  int? _id;
  FlashSaleGoodsInfoModel info = FlashSaleGoodsInfoModel.empty();
  ChewieController? chewieController;
  bool permission = false;
  void _updateBuilderVideo() => update([builderIdVideo]);
  VideoPlayerController? playerVC;

  ///观看方式 1:免费次数 2：vip观看 3： 金币观看 4：试看
  int lookType() {
    /////视频类型：0-普通视频 1-VIP视频 2-付费视频
    int n = info.video!.videoType!;
    switch (n) {
      case 0:
        return 1;
      case 1:
        return 2;
      case 2:
        return 3;
      default:
        return 0;
    }
  }

  ///上报观影记录
  Future uploadWatchRC() async {
    final video = info.video;
    if (playerVC == null || video == null) return;
    final current = playerVC!.value.position.inSeconds;
    if (video.canWatch == true && current > 5) {
      //上报
      Api.uploadWatchRc(
        duration: video.playTime ?? 0,
        lookType: lookType(),
        videoId: video.videoId ?? 0,
        progress: current,
      );
    }
  }

  /// 获取视频详情
  Future fetchVideoInfo() async {
    change(null, status: RxStatus.loading());
    if (_id == null) {
      change(null, status: RxStatus.error());
      return;
    }
    final resp = await Api.fetchFlashSaleGoodsInfo(_id!);
    if (resp == null) {
      change(null, status: RxStatus.error());
      return;
    }
    _changeVideoSource(resp);
    info = resp;
    change(null, status: RxStatus.success());
  }

  void _changeVideoSource(FlashSaleGoodsInfoModel resp) {
    final playPath = Environment.buildAuthPlayUrl(
        videoUrl: resp.video?.videoUrl, authKey: resp.video?.authKey);
    playerVC =
        VideoPlayerController.networkUrl(playPath, formatHint: VideoFormat.hls);
    final w = resp.video?.width ?? 16.0;
    final h = resp.video?.height ?? 9.0;
    final asp = w / h;
    chewieController = ChewieController(
      videoPlayerController: playerVC!,
      autoInitialize: true,
      autoPlay: !kIsWeb,
      showOptions: false,
      looping: true,
      aspectRatio: asp,
      allowFullScreen: true,
      allowMuting: true,
      deviceOrientationsOnEnterFullScreen: [DeviceOrientation.landscapeRight],
      allowPlaybackSpeedChanging: true,
      showControlsOnInitialize: true,
      customControls: const AvWebCustomControls(),
      allowedScreenSleep: false,
      progressIndicatorDelay: null,
      placeholder: Container(color: Colors.black),
      bufferingBuilder: (context) => const AvPlayerLoading(),
    );
    playerVC!.addListener(_playerListenerAction);
    permission = resp.video?.canWatch == false;
  }

  void _playerListenerAction() {
    if (playerVC == null || info.video == null) return;
    final videoValue = playerVC!.value;
    final current = videoValue.position.inSeconds;
    final total = videoValue.duration.inSeconds;
    if (current != 0 && current == total) {
      permission = info.video!.canWatch == false;
      _updateBuilderVideo();
    }
  }

  void onBuyVip() {
    if (Get.find<UserService>().user.loginStatus == 2) {
      Get.toNamed(Routes.loginregist);
      return;
    }
    Get.toVip();
  }

  void onBuyByGold() async {
    if (Get.find<UserService>().user.loginStatus == 2) {
      Get.toNamed(Routes.loginregist);
      return;
    }
    if (_id == null) return;
    final userService = Get.find<UserService>();
    if (!userService.checkGold(info.flashSalePrice)) {
      ApiCode.defaultGoldLackHandler();
      return;
    }
    ConfirmBuyBottomSheet(
      priceText: '${info.flashSalePriceText}金币',
      onTapConfirm: _onConfirmBuy,
    ).show();
  }

  Future<void> _onConfirmBuy() async {
    final resp =
        await FutureLoadingDialog(Api.buyFlashSaleGoods(_id!)).showUnsafe();
    ApiCode.handle(
      resp,
      successToast: '购买成功',
      onSuccess: () => fetchVideoInfo(),
    );
  }

//设置权限
  void setPermission(bool v) {
    permission = v;
    if (v == false) playerVC!.play();
    _updateBuilderVideo();
  }

  @override
  void onInit() {
    _id = int.tryParse(Get.parameters['id'] ?? '');
    fetchVideoInfo();
    super.onInit();
  }

  void destory() {
    playerVC?.pause();
    playerVC?.removeListener(_playerListenerAction);
    chewieController?.dispose();
    playerVC?.dispose();
    uploadWatchRC();
  }

  @override
  void onClose() {
    destory();
    super.onClose();
  }
}
