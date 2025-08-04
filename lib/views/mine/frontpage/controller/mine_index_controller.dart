/*
 * @Author: wangdazhuang
 * @Date: 2024-08-30 15:55:20
 * @LastEditTime: 2024-11-01 14:23:55
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/views/mine/frontpage/controller/mine_index_controller.dart
 */
import 'dart:async';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/utils.dart';
import 'package:get/get.dart';
import '../../../../services/storage_service.dart';
import '../../../../services/user_service.dart';

class MineIndexController extends GetxController {
  final service = Get.find<StorageService>();
  int count = 0;
  final us = Get.find<UserService>();
  String vipSrc = AppImagePath.mine_img_vip_open;
  String vipTitle = "你还未开通会员";
  var gold = 0.0.obs;
  bool loginOut = false; //是否退出

  get userInfo => us.user;

  Future getUserInfo() async {
    await us.updateAPIUserInfo();
    count = userInfo.freeWatches! - userInfo.watched! > 0
        ? userInfo.freeWatches! - userInfo.watched!
        : 0;
    vipSrc = us.isVIP
        ? AppImagePath.mine_img_vip_upgrade
        : AppImagePath.mine_img_vip_open;
    vipTitle = userInfo.expiredVip!.isEmpty
        ? "你还未开通会员"
        : '${Utils.dateFmt(userInfo.expiredVip!, [
                "yyyy",
                "-",
                "mm",
                "-",
                "dd"
              ])}到期';
    loginOut = userInfo.loginStatus == 2 ? true : false;
    update();
  }

  get assets => us.assets;

  Future getAssetsInfo() async {
    await us.updateAPIAssetsInfo();
    gold.value = us.assets.gold!;
    update();
  }

  ///回调通知刷新
  void controllRefreshPage() {
    getUserInfo();
    getAssetsInfo();
  }

  @override
  void onReady() {
    super.onReady();
    if (GetPlatform.isWeb) return;
    jumpAccount();
  }

  void jumpAccount() {
    if (service.isMineFirst == false && us.user.account!.isEmpty) {
      service.saveMineFirst(true);
      Get.toNamed(Routes.accountcredentials);
    }
  }
}
