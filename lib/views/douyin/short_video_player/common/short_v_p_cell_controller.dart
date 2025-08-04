import 'dart:async';

import 'package:f69_app/model/resource/resource_video_model.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../../components/diolog/dialog.dart';
import '../../../../components/easy_toast.dart';
import '../../../../components/generic_player/generic_player.dart';
import '../../../../components/popup/dialog/future_loading_dialog.dart';
import '../../../../components/popups/buy_fail_dialog.dart';
import '../../../../http/api/api.dart';
import '../../../../services/storage_service.dart';
import '../../../../services/user_service.dart';
import '../../../../utils/busy_future.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/initAdvertisementInfo.dart';
import '../../../../utils/logger.dart';
import '../short_video_player_page_controller.dart';
import 'short_video_model.dart';

class ShortVPCellController extends GetxController with BusyFuture, StateMixin {
  late final ShortVideoModel _video;
  final _videoInited = Completer<bool>(); // _video 是否初始化

  final showMuteButton = kIsWeb;
  final initVolume = kIsWeb ? .0 : 100.0;

  final muted = false.obs;

  final playerController = GenericPlayerController();
  late ShortVideoPlayerPageController pageController;
  final topAdsClosed = false.obs;
  final clearMode = false.obs;

  late final StreamSubscription? _settingPlaySpeedSubs;

  ///清屏模式
  void toggleClearMode() {
    clearMode.value = !clearMode.value;
    update();
  }

  void init(
    ShortVideoModel video, {
    required ShortVideoPlayerPageController pageController,
  }) {
    logger.d('init video index:${video.index}, ${video.detail?.title}');
    if (!_videoInited.isCompleted) {
      _video = video;
      this.pageController = pageController;
      _settingPlaySpeedSubs = storageService.listen(
        StorageKey.shortSettingPlaySpeed,
        (_) => _refreshSettingPlaySpeed(),
      );
      _resetMuted(initVolume);
      _refreshSettingPlaySpeed();

      refreshPlayer();
      _videoInited.complete(true);
    }
  }

  ShortVideoModel get video => _video;

  void _refreshSettingPlaySpeed() {
    playerController.setSpeed(storageService.shortSettingPlaySpeed);
  }

  void _playOrPause() {
    if (isClosed) return;
    if (pageController.pageVisible &&
        pageController.currentIndex == video.index) {
      playerController.play();
    } else {
      playerController.pause();
    }
  }

  void onTapCloseTopAds() => topAdsClosed.value = true;

  void onPageVisibleChange(bool pageVisible) => _playOrPause();

  void onPageIndexChange(int pageIndex) => _playOrPause();

  void onTapGoldBuy() => _buyAction();

  void onTapSelectCdnConfirm(CdnRsp cdnRsp) {
    if (video.detail == null) return;
    if (cdnRsp.id == video.detail!.cdnRes?.id) return;
    video.detail!.cdnRes = cdnRsp;
    refreshPlayer();
  }

  void onToggleVolume() {
    if (muted.value) {
      playerController.setVolume(100);
    } else {
      playerController.setVolume(0);
    }
  }

  void _reloadAfterBuySuccess() {
    video.fetchDetail(forceRetry: true);
    waitLoadingDetail();
  }

  // 购买
  Future _buyAction() async {
    if (video.detail == null) return;
    final detail = video.detail!;
    final userService = Get.find<UserService>();
    final goldOk = userService.checkGold(detail.price!);
    if (!goldOk) {
      BuyFailDialog().show();
      return;
    }
    final context = Get.context;
    if (context == null) return;
    // showToPayDialog(
    //   context,
    //   discountPrice: detail.discountPrice,
    //   originPrice: detail.price ?? 0,
    //   onPay: () async {
    //     final ok = await FutureLoadingDialog(
    //       Api.buyVideoAction(videoId: detail.videoId ?? 0),
    //       tips: '金币购买中...',
    //     ).show();
    //     if (ok != true) return;
    //     EasyToast.show('购买成功!');
    //     userService.updateAPIAssetsInfo();
    //     _reloadAfterBuySuccess();
    //   },
    // );
  }

  // Future<void> toggleMute() async {
  //   final volume = webVolume.value;
  //   if (volume != 100) {
  //     await player?.setVolume(100);
  //     webVolume.value = 100;
  //   } else {
  //     await player?.setVolume(0);
  //     webVolume.value = 0;
  //   }
  // }

  Future<void> refreshPlayer() async {
    final detail = await _video.fetchDetail();
    if (isClosed) return;
    if (detail == null) return;
    final videoURL = detail.authPlayUrl.toString();
    logger.d('播放地址>>>>>$videoURL');
    // 全部刷新
    change(null, status: RxStatus.success());
  }

  void onPlayCompleted(bool completed) {
    if (isClosed) return;
    if (!completed) return;
    pageController.onPlayerCompleted();
    _showReasonTypeDialogIfNeed();
  }

  void _showReasonTypeDialogIfNeed() {
    final detail = video.detail;
    final context = Get.context;
    if (context == null || detail == null || detail.canWatch == true) return;
    final reasonType = detail.reasonType;
    if (reasonType == VideoReasonTypeValueEnum.VIP) {
      // showToOpenVipDialog(context, unique: true);
    } else if (reasonType == VideoReasonTypeValueEnum.NeedPay) {
      // showToPayDialog(
      //   context,
      //   discountPrice: detail.discountPrice,
      //   originPrice: detail.price ?? 0,
      //   unique: true,
      // );
    }
  }

  void _resetMuted(double volume) {
    muted.value = volume == .0;
  }

  void onVolume(double vol) {
    if (isClosed) return;
    _resetMuted(vol);
    // pageController.volume = vol;
  }

  void waitLoadingDetail({bool forceRetry = false}) async {
    change(null, status: RxStatus.loading());
    await _videoInited.future;
    await _video.fetchDetail(forceRetry: forceRetry);
    if (isClosed) return;
    if (_video.detail == null) {
      change(null, status: RxStatus.error());
    } else {
      change(null, status: RxStatus.success());
    }
  }

  @override
  void onInit() {
    logger.d('Short cell set onInit ...');
    waitLoadingDetail();
    super.onInit();
  }

  @override
  void onClose() {
    logger.d(
        'short player dispose index:${_video.index}, ${_video.detail?.title}');
    // _disposePlayer();
    _settingPlaySpeedSubs?.cancel();

    super.onClose();
  }
}
