import '../components/popup/dialog/base_confirm_dialog.dart';
import '../routes/routes.dart';
import 'package:get/get.dart';

class BuyFailDialog extends BaseConfirmDialog {
  BuyFailDialog.toRecharge({String? desc})
      : super(
          titleText: '支付失败',
          descText: desc ?? '金币不足暂时无法购买',
          cancelText: '取消',
          confirmText: '立即充值',
          onConfirm: () => Get.toWallet(),
          autoBackOnCancel: true,
          autoBackOnConfirm: true,
        );
}
