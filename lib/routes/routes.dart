/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-24 10:51:11
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-21 14:15:42
 * @FilePath: /f69_app/lib/routes/routes.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/model/video_base_model.dart';
import 'package:f69_app/utils/ad_jump.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:get/get.dart';

import '../views/player/controllers/video_play_controller.dart';

abstract class Routes {
  Routes._();

  static const no_net_work = '/no_net_work';
  static const noSignal = '/no_signal';
  static const main = '/home';

  // home_tab
  static const jhs = '/jhs';
  static const jhsDetail = '/jhs/detail';
  static const flashSale = '/flashsale';
  static const flashSaleDetail = '/flashsale/detail';
  static const myPurchase = '/mypurchases';
  static const stationDetail = '/station/detail';
  static const theme = '/theme';

  static const launch = '/launch';
  static const videoplay = '/videoplay';
  static const search = '/search';
  static const searchresult = '/searchresult';
  static const homemenu = '/homemenu';
  static const videotag = '/videotag';
  static const tagvideos = '/tagvideos';
  static const producer = '/producer';
  static const creatorlist = '/creatorlist';
  static const starlist = '/starlist';
  static const personmain = "/personmain";
  static const vip = '/vip';
  static const recharge = '/recharge';
  static const vipRecord = '/vipRecord';
  static const rechargeRecord = '/rechargeRecord';
  static const share = '/share'; //我的分享
  static const shareRecord = '/shareRecord';
  static const annews = '/annews';
  static const commonplayer = '/commonplayer';
  static const webview = '/webview';
  static const favorite = '/mine/favorite';
  static const watch = '/mine/watch';
  static const buy = '/mine/buy';
  static const attention = '/mine/attention';
  static const service = '/mine/service';
  static const loginregist = '/loginregist';

  static const minemessagepage = '/mine/message';
  static const accountcredentials = '/mine/accountcredentials';
  static const editusername = '/mine/editusername';
  static const edituserintroduction = '/mine/edituserintroduction';
  static const settingaccountpwd = '/mine/settingaccountpwd';
  static const edituserinfo = '/mine/edituserinfo';
  static const imageviewer = '/imageviewer';
  static const rechargehint = '/rechargehint';
  static const retrieveaccount = '/mine/retrieveaccount';
  static const scannercode = '/mine/scannercode';
  static const siginin = '/mine/siginin';
  static const minedynamic = '/mine/minedynamic';

  //short
  static const shortvideoplayer = '/shortvideoplayer';
  static const shortTagDetail = '/short/tag/detail';

  /// resource
  static const resourceReleasePage = '/resource/resourceReleasePage';

  /// resource
  // static const resourceDetail = '/resource/detail';

  /// community
  static const communityDetail = '/community/communityDetail';
  static const topicDetail = '/community/topicDetail';
}

// 带参页面，统一写到这里
extension ToNamedWithParamsGet on GetInterface {
  offHome() => offNamed(Routes.main);

  toJhsDetail({required int id}) => toNamed(
        Routes.jhsDetail,
        parameters: {'id': id.toString()},
      );

  ///金币充值
  toWallet() => Get.toNamed(Routes.recharge);

  ///VIP充值
  toVip() => Get.toNamed(Routes.vip);

  toPlayVideo({required int videoId}) {
    if (Get.isRegistered<VideoPlayController>()) {
      final vc = Get.find<VideoPlayController>();
      vc.fetchVideoById(videoId);
      until(
          (route) => (route.settings.name ?? '').startsWith(Routes.videoplay));
      return;
    }
    toNamed(
      Routes.videoplay,
      parameters: {
        'id': videoId.toString(),
      },
    );
  }

  toPersoMain({required int userId}) => toNamed(
        Routes.personmain,
        parameters: {
          'id': userId.toString(),
        },
      );

  toFlashSaleDetail({required int id}) => toNamed(
        Routes.flashSaleDetail,
        parameters: {'id': id.toString()},
      );

  toComonVideoPlay({required String url}) => toNamed(
        Routes.commonplayer,
        arguments: url,
      );

  toStationDetail(int id) => toNamed(
        Routes.stationDetail,
        parameters: {'id': id.toString()},
      );

  toAiHome() => jump2Ai();

  toImageViewer(List<String> images, {int? currentIndex}) => toNamed(
        Routes.imageviewer,
        arguments: images,
        parameters: currentIndex != null
            ? {
                "index": currentIndex.toString(),
              }
            : {},
      );

  toShortVideoPlay(List<VideoBaseModel> items, {required int? initId}) =>
      toNamed(
        Routes.shortvideoplayer,
        arguments: {'videos': items, 'initId': initId},
      );

  toShortTagDetail(String tagsTitles) => toNamed(
        Routes.shortTagDetail,
        arguments: tagsTitles,
      );

  toTheme(int id, {required VideoMarkType videoMark}) => toNamed(
        Routes.theme,
        arguments: {
          'id': id,
          'videoMark': videoMark,
        },
      );

  // toProductDetail({required int id}) => toNamed(
  //       Routes.productDetail,
  //       parameters: {'id': id.toString()},
  //     );

  // toResourceDetail({required int id}) => toNamed(
  //       Routes.resourceDetail,
  //       parameters: {'id': id.toString()},
  //     );

  toTopicDetail({required String name}) => toNamed(
        Routes.topicDetail,
        parameters: {
          'name': name,
        },
      );

  toCommunityDetail({required int dynamicId}) => toNamed(
        Routes.communityDetail,
        parameters: {
          'dynamicId': '$dynamicId',
        },
      );
}
