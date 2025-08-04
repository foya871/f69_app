import 'package:f69_app/components/diolog/dialog.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/user/user_info_model.dart';
import 'package:get/get.dart';

import '../../../../components/easy_toast.dart';
import '../../../../services/storage_service.dart';
import '../../../../services/user_service.dart';
import '../../../../utils/loading_dialog.dart';

class LoginRegisterController extends GetxController {
  final localStore = Get.find<StorageService>();
  final us = Get.find<UserService>();

  Future postLogin(String account, String password) async {
    showCustomDialog(Get.context!, "登录中,请稍候..");
    try {
      UserInfo? result = await httpInstance.post(
          url: 'user/account/login',
          body: {
            'account': account.trim(),
            'password': password.trim(),
          },
          complete: UserInfo.fromJson);
      if (result != null) {
        showToast('登录成功');
        await localStore.saveUserInfo(result);
        Get.back();
      }
    } catch (_) {}
    closeDialog(Get.context!);
  }

  Future postRegister(String account, String pwd) async {
    showCustomDialog(Get.context!, "注册中,请稍候..");
    try {
      final resp = await httpInstance.post(
          url: 'user/register',
          body: {
            "account": account.trim(),
            "password": pwd.trim(),
          },
          complete: UserInfo.fromJson);
      if (resp is UserInfo) {
        await localStore.saveUserInfo(resp);
        EasyToast.show("注册成功");
        Get.back();
      }
    } catch (_) {}
    closeDialog(Get.context!);
  }
}
