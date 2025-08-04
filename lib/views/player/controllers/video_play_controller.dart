/*
 * @Author: wangdazhuang
 * @Date: 2024-08-19 11:56:27
 * @LastEditTime: 2025-07-19 18:55:47
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/views/player/controllers/video_play_controller.dart
 */

import 'dart:async';
import 'dart:math';

import 'package:f69_app/components/announcement/announcement.dart';
import 'package:f69_app/components/common_permission_alert.dart';
import 'package:f69_app/components/easy_toast.dart';
import 'package:f69_app/http/api/api.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/advertisements/ad_resp_model.dart';
import 'package:f69_app/model/play/play_small_ad_model.dart';
import 'package:f69_app/model/play/video_detail_model.dart';
import 'package:f69_app/services/user_service.dart';
import 'package:f69_app/utils/logger.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import '../../../env/environment_service.dart';
import '../../../model/blogger/blogger_models.dart';
import '../../../model/video_base_model.dart';
import '../../../routes/routes.dart';
import '../../../utils/enum.dart';
import '../../../utils/initAdvertisementInfo.dart';

class VideoPlayController extends GetxController with StateMixin {
  static const _asp = 16.0 / 9.0;

  static double get videoH => Get.width / _asp;
  static const playerControllerIdentifier = 'VideoPlayController';

  bool _requesting = false;
  int currentVideoId = 0;
  bool showePermissionUI = false;
  bool playerInitialized = false;
  bool _start2Play = false;

  ///左下角倒计时广告
  ValueNotifier<int> markAdCount = ValueNotifier<int>(0);
  AdvertisementInfos markAd = AdvertisementInfos.fromJson({});
  Timer? markAdTimer;

  VideoDetail currentVideo = VideoDetail();
  List<VideoBaseModel> relatedItems = [];
  PlaySmallAd smallAd = PlaySmallAd();
  List<AdvertisementInfos> ads = [];
  BloggerModel bloggerModel = BloggerModel.fromJson({});

  final adItems = initSequenceAdvertisementInfo(AdPlaceNameEnum.PLAY_MARK);

  ///暂停广告
  AdvertisementInfos? stopAd;
  bool showStopAd = false;

  /// 覆盖在播放器上的广告
  ValueNotifier<int> coverAdCount = ValueNotifier<int>(0);
  AdvertisementInfos coverAd = AdvertisementInfos.fromJson({});
  Timer? coverTimer;

  VideoController? playerVC;
  Player? player;

  ///监听相关
  StreamSubscription<bool>? _completePosSubs;
  StreamSubscription<bool>? _playingSubs;
  StreamSubscription<Duration>? _postionSubs;

  void _updateUI() => update([VideoPlayController.playerControllerIdentifier]);

  void _updateUserInfoAndAssets() => Get.find<UserService>().updateAll();

  double get _gold => Get.find<UserService>().assets.gold ?? 0;

  bool get _isVIP => (Get.find<UserService>().user.vipType ?? 0) > 0;

  double get videoAsp {
    var w = currentVideo.width ?? 0.0;
    if (w == 0) w = 16.0;
    var h = currentVideo.height ?? 0.0;
    if (h == 0) h = 9.0;
    return w / h;
  }

  ///左下角小图标广告
  void resetmarkAd() {
    markAdTimer?.cancel();
    if (adItems.isNotEmpty) {
      //随机取一个
      final randomIndex = Random().nextInt(adItems.length);
      markAd = adItems[randomIndex];
      markAdCount.value = markAd.minStaySecond ?? 15;
    }
  }

  ///暂停广告
  void resetStopAd() {
    final items = initSequenceAdvertisementInfo(AdPlaceNameEnum.VIDEO_PAUSED);
    if (items.isNotEmpty) {
      final randomIndex = Random().nextInt(items.length);
      stopAd = items[randomIndex];
    }
  }

  ///覆盖的广告
  void resetCoverAd() {
    coverTimer?.cancel();
    if (!_isVIP) {
      final items = initSequenceAdvertisementInfo(AdPlaceNameEnum.PLAY_ADVERT);
      if (items.isNotEmpty) {
        final index = Random().nextInt(items.length);
        coverAdCount.value = 0;
        final item = items[index];
        coverAdCount.value = item.minStaySecond ?? 10;
        coverAd = item;
        coverTimer = Timer.periodic(
          const Duration(seconds: 1),
          (timer) {
            if (coverAdCount.value > 0) {
              coverAdCount.value -= 1;
              if (player?.state.playing == true) {
                player?.pause();
              }
            } else {
              timer.cancel();
              if (player?.state.playing != true) {
                player?.play();
              }
            }
            _updateUI();
          },
        );
      }
    }
  }

  /// 播放之前的重置
  void _resetAllBeforePlay() {
    resetmarkAd();
    resetStopAd();
    resetCoverAd();
    showePermissionUI = false;
    playerInitialized = false;
    _updateUI();
  }

  ///左下角倒计时
  _markAdCountDown() {
    if (adItems.isEmpty) return;
    markAdTimer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (markAdCount.value > 0) {
          markAdCount.value -= 1;
        } else {
          timer.cancel();
        }
        _updateUI();
      },
    );
  }

  //切换播放源
  fetchVideoById(int videoId) async {
    _start2Play = false;
    change(null, status: RxStatus.loading());
    _reportWatchRC();
    _resetAllBeforePlay();
    VideoDetail? result = await Api.fetchVideoDetailByVideoId(videoId: videoId);
    if (result == null) return;
    currentVideo = result;
    _updateUI();
    final playPath = Environment.buildAuthPlayUrlString(
      videoUrl: result.videoUrl,
      authKey: result.authKey,
    );
    change(null, status: RxStatus.success());
    _changePlayPath(playPath);
    _fetchGuessLikeList(videoId);
    _fetchVideoProducer(currentVideo.userId!);
  }

  ///换播放器的源
  void _changePlayPath(String playPath) async {
    playerInitialized = false;
    showePermissionUI = false;

    if (player == null) {
      _initPlayerWithConfig(playPath);
    } else {
      await _reportWatchRC();
      await player?.pause();
      await player?.stop();
      player?.open(Media(playPath));
      playerInitialized = true;
      _markAdCountDown();
      _updateUI();
    }
  }

  void _initPlayerWithConfig(String playPath) async {
    logger.d("playPath:>>>>$playPath");
    final config = PlayerConfiguration(
      muted: false, //web下静音可以实现自动播放
      title: '',
      osc: true,
      ready: () {
        playerInitialized = true;
        _updateUI();
        _markAdCountDown();
      },
    );
    player = Player(configuration: config);
    playerVC = VideoController(
      player!,
      configuration: const VideoControllerConfiguration(
        androidAttachSurfaceAfterVideoParameters: true,
      ),
    );
    player!.open(Media(playPath));
    _addVideoListeners();
  }

  ///监听
  void _addVideoListeners() {
    ///是否正在播放
    _playingSubs = player!.stream.playing.listen((event) {
      if (event) {
        ///正在播放
        if (showStopAd) {
          showPauseAd(false);
        }
      } else {
        ///暂停了
        if (!showStopAd) {
          showPauseAd(true);
        }
      }
    });

    if (_playingSubs?.isPaused == true) {
      _playingSubs?.resume();
    }

    ///播放完成
    _completePosSubs = player!.stream.completed.listen((event) {
      if (event) {
        if (!showePermissionUI) {
          setPermission(currentVideo.canWatch == false);
        }
      }
    });
    if (_completePosSubs?.isPaused == true) {
      _completePosSubs?.resume();
    }

    _postionSubs = player!.stream.position.listen((pos) async {
      if (pos.inMilliseconds > 500 && !kIsWeb && !_start2Play) {
        _start2Play = true;
        await player!.seek(Duration.zero);
        player!.play();
      }
    });
  }

  //设置权限
  void setPermission(bool v) {
    showePermissionUI = v;
    _updateUI();
  }

  @override
  void onInit() {
    showAllEntranceAds(
        justBullet: true,
        dismissAction: () {
          _updateUserInfoAndAssets();
          currentVideoId = int.tryParse(Get.parameters['id'] ?? '') ?? 0;
          assert(currentVideoId != 0, 'videoId can not be null or zero vlaue!');
          if (currentVideoId == 0) return;

          ///初始化操作
          fetchSmallAd();
          ads = initSequenceAdvertisementInfo(AdPlaceNameEnum.DETAILS_PAGE);
          fetchVideoById(currentVideoId);
        });
    super.onInit();
  }

  @override
  void onClose() {
    _reportWatchRC();
    logger.d("destroy called,release memory!");
    _playingSubs?.cancel();
    _completePosSubs?.cancel();
    _postionSubs?.cancel();
    markAdTimer?.cancel();
    coverTimer?.cancel();
    player?.dispose();
    super.onClose();
  }

  ///切换暂停广告
  void showPauseAd(bool show) {
    showStopAd = show;
    _updateUI();
  }

  ///业务代码

  ///获取出品方
  _fetchVideoProducer(int userId) async {
    final result = await Api.fetchBloggerByUserId(userId: userId);
    if (result != null) {
      bloggerModel = result;
    }
  }

  //猜你喜欢
  _fetchGuessLikeList(int videoId) async {
    final result = await Api.fetchGuessLikeList(videoId: videoId);
    relatedItems = result;
    _updateUI();
  }

  //顶部小广告
  Future fetchSmallAd() async {
    try {
      final resp = await httpInstance.get<PlaySmallAd>(
          url: "video/publicity/get", complete: PlaySmallAd.fromJson);
      if (resp is PlaySmallAd) {
        smallAd = resp;
        _updateUI();
      }
    } catch (_) {}
  }

  //点赞
  Future likeAction() async {
    if (currentVideo.videoId == null) {
      return;
    }
    try {
      if (_requesting) {
        return;
      }
      _requesting = true;
      await httpInstance.post(
          url: currentVideo.like! ? 'video/cancelVideoLike' : 'video/likeVideo',
          body: {"videoId": currentVideo.videoId!});
      _requesting = false;
      currentVideo.like = !currentVideo.like!;
      currentVideo.fakeLikes = currentVideo.like!
          ? currentVideo.fakeLikes! + 1
          : currentVideo.fakeLikes! - 1;
      _updateUI();
    } catch (_) {
      _requesting = false;
    }
  }

  //收藏
  Future collectAction() async {
    if (currentVideo.videoId == null) {
      return;
    }
    try {
      if (_requesting) {
        return;
      }
      _requesting = true;
      await httpInstance.post(
          url: currentVideo.favorite!
              ? 'video/cancelVideoFavorite'
              : 'video/favoriteVideo',
          body: {"videoId": currentVideo.videoId!});
      _requesting = false;
      currentVideo.favorite = !currentVideo.favorite!;
      _updateUI();
    } catch (_) {
      _requesting = false;
    }
  }

  /// 购买
  Future buyAction() async {
    if (currentVideo.videoId == null) {
      return;
    }
    if (_gold < currentVideo.price!) {
      permission_alert(
        Get.context!,
        desc: "余额不足,请前往充值",
        oktitle: "去充值",
        okAction: () {
          Get.toWallet();
        },
      );
      return;
    }

    try {
      if (_requesting) return;
      _requesting = true;
      final _ = await httpInstance.post(
          url: "tran/pur/video", body: {"videoId": currentVideo.videoId!});
      currentVideo.canWatch = true;
      showePermissionUI = false;
      EasyToast.show("购买成功!");
      fetchVideoById(currentVideo.videoId!);
      _updateUserInfoAndAssets();
    } catch (_) {
    } finally {
      _requesting = false;
    }
  }

  ///观看方式 1:免费次数 2：vip观看 3： 金币观看 4：试看
  int lookType() {
    /////视频类型：0-普通视频 1-VIP视频 2-付费视频
    int n = currentVideo.videoType!;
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
  _reportWatchRC() async {
    final current = player?.state.position.inSeconds ?? 0;
    if (currentVideo.canWatch == false) return;
    if (current < 5) return;
    await Api.uploadWatchRc(
        duration: currentVideo.playTime ?? 0,
        lookType: lookType(),
        videoId: currentVideoId,
        progress: current);
  }
}
