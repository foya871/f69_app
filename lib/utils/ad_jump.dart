/*
 * @Author: wangdazhuang
 * @Date: 2024-08-23 10:41:49
 * @LastEditTime: 2025-06-21 15:01:48
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/utils/ad_jump.dart
 */
import 'package:f69_app/components/diolog/dialog.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/advertisements/ad_resp_model.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/services/storage_service.dart';
import 'package:f69_app/utils/logger.dart';
import 'package:f69_app/views/webview/webview_page.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' as ddd;
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:universal_html/html.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../env/environment_service.dart';
import '../views/games/game_detail.dart';

const urlPrefix = 'f69://f69//';

abstract class JumpProtocolEnum {
  //视频 "f69://f69//video?videoId=123"
  static const video = 'video';
  //活动 "f69://f69//activity?url=https://www.baidu.com";
  static const activity = "activity";
  //会员  "f69://f69//rech";
  static const rech = 'rech';
  //钱包  "f69://f69//wall";
  static const wall = 'wall';
  //分享  "f69://f69//share";
  static const share = 'share';
  //加群  "f69://f69//group";
  static const group = 'group';
  //聚划算  "f69://f69//jhs";
  static const jhs = 'jhs';
  //秒杀  "f69://f69//ms";
  static const ms = 'ms';
  //博主主页  "f69://f69//blogger?bloggerId=123";
  static const blogger = 'blogger';
  //游戏"f69://f69//game?gameId=123";
  static const game = 'game';
}

//点击上报
void clickAdReport(params) async {
  await httpInstance.post(url: 'sys/click/upload', body: params);
}

// 跳转外部链接
void jumpExternalAddress(String url, params) async {
  if (params != null) {
    clickAdReport(params);
  }
  Uri? path = Uri.tryParse(url);
  if (path == null) {
    logger.d('jumpExternalAddress bad url');
    return;
  }
  if (kIsWeb) {
    window.open(url, '_blank', "noopener");
    return;
  }
  try {
    if (!await canLaunchUrl(path)) {
      logger.d('jumpExternalAddress can not launch url:$url');
      return;
    }

    if (!await launchUrl(path, mode: LaunchMode.externalApplication)) {
      logger.d('jumpExternalAddress launch fail url:$url');
    }
  } catch (e) {
    logger.d('jumpExternalAddress launch fail url:$url e:$e');
  }
}

void jump2Ai() {
  ///跳转AI
  final localStore = Get.find<StorageService>();
  final token = localStore.token ?? '';
  final aiLink = localStore.aiLink ?? '';
  if (aiLink.isEmpty) {
    showToast('ai链接非法!');
    return;
  }

  if (token.isEmpty) {
    showToast('token非法!');
    return;
  }

  ///https://aiall.sexbar.site
  final url = '$aiLink?token=$token&theme=dark&app=69sp';
  _jumpInnnerWebView(jumUrl: url);
}

void _jumpInnnerWebView({required String jumUrl}) {
  ddd.Navigator.push(
    Get.context!,
    MaterialPageRoute(builder: (BuildContext context) {
      return AppWebViewPage(
        url: jumUrl,
      );
    }),
  );
}

//跳转内部
void jumpInternalAddress(String url) {
  if (SmartDialog.checkExist()) SmartDialog.dismiss();
  final adJumpAddress = url.substring(urlPrefix.length);
  if (adJumpAddress.startsWith(JumpProtocolEnum.video)) {
    final videoId = url.split('=')[1];
    //跳视频播放
    Get.toPlayVideo(videoId: int.parse(videoId));
  }

  if (adJumpAddress.startsWith(JumpProtocolEnum.blogger)) {
    final id = url.split('=')[1];
    //跳博主详情
    Get.toPersoMain(userId: int.parse(id));
    return;
  }

  if (adJumpAddress.startsWith(JumpProtocolEnum.game)) {
    final id = url.split('=')[1];
    //游戏详情
    ddd.Navigator.push(
      Get.context!,
      MaterialPageRoute(
        builder: (context) => GameDetailViewPage(
          id: int.parse(id),
        ),
      ),
    );
    return;
  }

  if (adJumpAddress.startsWith(JumpProtocolEnum.activity)) {
    //跳活动
    final storageService = Get.find<StorageService>();
    final token = storageService.token;
    final jumpurl = '${url.split('=')[1]}?token=$token';
    ddd.Navigator.push(
      Get.context!,
      MaterialPageRoute(builder: (BuildContext context) {
        return AppWebViewPage(
          url: jumpurl,
        );
      }),
    );
    return;
  }
  if (adJumpAddress.startsWith(JumpProtocolEnum.rech)) {
    //跳会员
    Get.toVip();
    return;
  }

  if (adJumpAddress.startsWith(JumpProtocolEnum.jhs)) {
    //聚划算
    Get.toNamed(Routes.jhs);
    return;
  }

  if (adJumpAddress.startsWith(JumpProtocolEnum.ms)) {
    //秒杀
    Get.toNamed(Routes.flashSale);
    return;
  }

  if (adJumpAddress.startsWith(JumpProtocolEnum.wall)) {
    //跳钱包
    Get.toWallet();
    return;
  }
  if (adJumpAddress.startsWith(JumpProtocolEnum.share)) {
    //跳分享
    Get.toNamed(Routes.share);
    return;
  }
  if (adJumpAddress.startsWith(JumpProtocolEnum.group)) {
    //跳加群
    // Get.toNamed(Routes.share);
    return;
  }
}

///在线客服
void kOnLineService({String onLineServiceUrl = ""}) {
  String url = onLineServiceUrl;
  if (url == "" || url.trim().isEmpty) {
    final address = Get.find<StorageService>().onlineAPI ?? '';
    if (address.isEmpty) return;
    url = (Environment.kbaseAPI + address).replaceFirst("api//", "");
  }
  launchUrlString(
    url,
    mode: LaunchMode.externalApplication,
    webViewConfiguration: const WebViewConfiguration(),
    browserConfiguration: const BrowserConfiguration(showTitle: true),
  );
}

void kAdjump(dynamic ad, adId, [type = 1]) {
  final params = adId == 0 ? null : {'adId': adId, 'type': type};
  if (ad == null) return;
  if (ad is String) {
    if (ad.startsWith(urlPrefix)) {
      //跳内部
      jumpInternalAddress(ad);
    } else {
      jumpExternalAddress(ad, params);
    }
  }
  if (ad is AdvertisementInfos && ad.adJump != null) {
    if (ad.adJump!.startsWith(urlPrefix)) {
      //跳内部
      jumpInternalAddress(ad.adJump!);
    } else {
      jumpExternalAddress(ad.adJump!, params);
    }
  }
}

void kAdInfoJump(AdvertisementInfos ad, [int type = 1]) =>
    kAdjump(ad, ad.adId, type);
