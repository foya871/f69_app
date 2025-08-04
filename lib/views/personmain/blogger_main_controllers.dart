/*
 * @Author: wangdazhuang
 * @Date: 2024-08-22 14:49:23
 * @LastEditTime: 2024-09-14 11:46:00
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/views/personmain/blogger_main_controllers.dart
 */
import 'package:f69_app/http/api/api.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/advertisements/ad_resp_model.dart';
import 'package:f69_app/model/user/user_info_model.dart';
import 'package:f69_app/model/video_base_model.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:f69_app/utils/initAdvertisementInfo.dart';
import 'package:get/get.dart';

class PersonMainController extends GetxController {
  UserInfo userInfo = UserInfo.fromJson({});
  bool _requesting = false;
  List<VideoBaseModel> representWorks = [];
  List<AdvertisementInfos> ads =
      initSequenceAdvertisementInfo(AdPlaceNameEnum.INDEXBANNER);

  /// 获取信息
  Future getInfoById(int userId) async {
    try {
      final s = await httpInstance.post(
          url: "user/base/info",
          body: {"userId": userId},
          complete: UserInfo.fromJson);
      if (s is UserInfo == false) {
        return;
      }
      userInfo = s;
      update();
    } catch (_) {}
  }

  //关注和取消关注
  Future focus() async {
    if (_requesting) {
      return;
    }
    _requesting = true;

    final ok = await Api.toogleAttentionUser(userInfo.userId!,
        attention: userInfo.attentionHe!);
    _requesting = false;
    if (!ok) return;
    userInfo.attentionHe = !userInfo.attentionHe!;
    update();
  }

  ///代表作品
  Future getRepresentWorks(int userId) async {
    try {
      final s = await httpInstance.get(
          url: "video/queryPersonVideoByType",
          queryMap: {
            "userId": userId,
            "masterWork": true,
          },
          complete: VideoBaseModel.fromJson);
      if (s is List<VideoBaseModel> == false) {
        return;
      }
      representWorks = s;
      update();
    } catch (_) {}
  }

  void resetData() {
    final userId = int.tryParse(Get.parameters['id'] ?? '') ?? 0;
    getInfoById(userId);
    getRepresentWorks(userId);
  }
}
