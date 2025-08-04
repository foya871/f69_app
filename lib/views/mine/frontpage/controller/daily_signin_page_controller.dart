import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../../../http/service/api_service.dart';
import '../../../../model/mine/daily_signin_model.dart';
import '../../../../routes/routes.dart';
import '../../../../services/user_service.dart';

class DailySigninPageController extends GetxController {
  final us = Get.find<UserService>();

  var signData = DailySignInRespModel();
  var isCheckIn = false.obs;
  var checkDayNo = 0.obs; //已经签到的第几天
  var gold = 0.0.obs;
  final titles = ["1金币", "1金币", "1金币", "1金币", "体验会员1天", "1金币", "体验会员3天"];

  @override
  void onInit() {
    getDailySignIn();
    getAssetsInfo();
  }

  jumpRecharge() {
    if (us.user.loginStatus == 2) {
      Get.toNamed(Routes.loginregist);
      return;
    }
    Get.toWallet();
  }

  Future<void> postCheckIn() async {
    if (us.user.loginStatus == 2) {
      Get.toNamed(Routes.loginregist);
      return;
    }
    if (isCheckIn.value == true) return;
    SmartDialog.showLoading(msg: "签到中..");
    await httpInstance.post(url: "checkin/today");
    getDailySignIn();
    getAssetsInfo();
    SmartDialog.dismiss();
  }

  Future getAssetsInfo() async {
    await us.updateAPIAssetsInfo();
    gold.value = us.assets.gold!;
  }

  Future getDailySignIn() async {
    signData = await httpInstance.get(
        url: "checkin/taskList", complete: DailySignInRespModel.fromJson);
    if (signData.isNull) return;
    if (signData is DailySignInRespModel) {
      isCheckIn.value = signData.status == 1 ? true : false;
      checkDayNo.value = signData.dayNo!;
    }
  }
}
