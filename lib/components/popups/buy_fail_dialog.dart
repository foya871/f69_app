/*
 * @Author: wdz
 * @Date: 2025-03-28 09:02:10
 * @LastEditTime: 2025-06-21 14:13:17
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/components/popups/buy_fail_dialog.dart
 */
import 'package:f69_app/utils/extension.dart';
import 'package:get/get.dart';

import '../../routes/routes.dart';
import '../../services/user_service.dart';
import '../popup/dialog/base_confirm_dialog.dart';

class BuyFailDialog extends BaseConfirmDialog {
  BuyFailDialog()
      : super(
          titleText: '金币余额不足',
          descText:
              '金币余额:${(Get.find<UserService>().assets.gold ?? .0).toStringAsShort()}',
          cancelText: '取消',
          confirmText: '立即充值',
          onConfirm: () => Get.toWallet(),
        );
}
