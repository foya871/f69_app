import 'package:f69_app/components/easy_toast.dart';
import 'package:f69_app/components/popup/dialog/future_loading_dialog.dart';
import 'package:f69_app/http/api/api.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/pay/recharge_request_model.dart';
import 'package:f69_app/model/mine/vip_card_model.dart';
import 'package:f69_app/model/mine/vip_container_model.dart';
import 'package:f69_app/model/mine/vip_privilege_model.dart';
import 'package:f69_app/model/pay/recharge_pay_type_model.dart';
import 'package:f69_app/model/user/user_info_model.dart';
import 'package:f69_app/popups/select_pay_type_bottom_sheet.dart';
import 'package:f69_app/services/storage_service.dart';
import 'package:f69_app/services/user_service.dart';
import 'package:f69_app/utils/ad_jump.dart';
import 'package:f69_app/views/mine/recharge/views/recharge_hint_page.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:universal_html/html.dart' show window;

class VipPageController extends GetxController {
  final us = Get.find<UserService>();
  final storageService = Get.find<StorageService>();
  var vipCard = VipCardModel.fromJson({});
  var vipCardList = <VipCardModel>[].obs;
  var vipPrivilegeList = <VipPrivilegeModel>[].obs;
  var vipRechargePayTypeList = <RechargePayTypeModel>[].obs;
  var logo = ''.obs;
  var nickName = ''.obs;
  var vipType = 0.obs;
  var cardName = ''.obs;
  var expiredTime = 0.obs;
  var disPrice = 0.0.obs;
  var bala = 0.0.obs; //余额
  var gold = 0.0.obs; //金币
  var payUrl = ''.obs;
  @override
  void onInit() {
    super.onInit();
    _getUserInfo();
    _getAssetsInfo();
    _getVipCardList();
  }

  UserInfo get user => us.user;

  Future _getUserInfo() async {
    await us.updateAPIUserInfo();
    logo.value = user.logo!;
    nickName.value = user.nickName!;
    vipType.value = user.vipType!;
  }

  get assets => us.assets;

  Future _getAssetsInfo() async {
    await us.updateAPIAssetsInfo();
    bala.value = assets.bala!;
    gold.value = assets.gold!;
  }

  Future _getVipCardList() async {
    try {
      final result = await httpInstance.get<VipContainerModel>(
          url: 'user/vip/card/list', complete: VipContainerModel.fromJson);
      if (result is VipContainerModel) {
        vipCardList.value = result.vipCardList ?? [];
        if (vipCardList.isNotEmpty) {
          for (var i = 0; i < vipCardList.length; i++) {
            vipCardList[i].types?.add(RechargePayTypeModel.balance());
          }
          vipRechargePayTypeList.value = vipCardList[0].types ?? [];
          vipCardList[0].isSelected = true;
          vipCard = vipCardList[0];
          vipPrivilegeList.value = vipCardList[0].privilege ?? [];
          cardName.value = vipCardList[0].cardName ?? '';
          expiredTime.value = vipCardList[0].expiredTime ?? 0;
          disPrice.value = vipCardList[0].disPrice ?? 0.0;
        }
      }
    } catch (_) {}
  }

  void onVipCardItem(int index) async {
    if (vipCardList.isNotEmpty) {
      for (var i = 0; i < vipCardList.length; i++) {
        vipCardList[i].isSelected = false;
      }
      vipCardList[index].isSelected = true;
      vipCard = vipCardList[index];
      vipPrivilegeList.value = vipCardList[index].privilege ?? [];
      vipRechargePayTypeList.value = vipCardList[index].types ?? [];
      cardName.value = vipCardList[index].cardName ?? '';
      expiredTime.value = vipCardList[index].expiredTime ?? 0;
      disPrice.value = vipCardList[index].disPrice ?? 0.0;
      vipCardList.refresh();
      vipPrivilegeList.refresh();
      vipRechargePayTypeList.refresh();
    }
  }

  void onSubmitVip() => DefaultSelectPayTypeBottomSheet(
        amount: disPrice.value.toString(),
        payTypes: vipRechargePayTypeList,
        onPay: (selected) async {
          if (selected.isBalance && bala < disPrice.value) {
            EasyToast.show('余额不足');
            return true;
          }
          var newWindow;
          if (kIsWeb && !selected.isBalance) {
            newWindow = window.open('', '_blank');
          }
          final result = await FutureLoadingDialog(
            Api.getRechargeUrl(
              RechargeRequestModel.vip(
                money: vipCard.disPrice.toString(),
                payType: selected,
                cardId: vipCard.cardId!,
              ),
            ),
          ).show();
          if (result == null) {
            if (selected.isBalance) {
              EasyToast.show('购买成功');
              _getUserInfo();
              _getAssetsInfo();
              return true;
            }
            return true;
          }
          Navigator.push(
              Get.context!,
              MaterialPageRoute(
                  builder: (context) => const RechargeHintPage()));
          payUrl.value = result.url;
          if (kIsWeb && !selected.isBalance) {
            newWindow.location.href = result.url;
          } else {
            jumpExternalAddress(payUrl.value, null);
          }
          return true;
        },
      ).show();
}
