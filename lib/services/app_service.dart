/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-20 09:39:28
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-21 14:36:49
 * @FilePath: /f69_app/lib/services/app_service.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'dart:async';
import 'package:f69_app/http/api/api.dart';
import 'package:f69_app/model/deduct/deduct_models.dart';
import 'package:f69_app/model/sys/sys_models.dart';
import 'package:get/get.dart';

class AppService extends GetxService {
  // late final PackageInfo packageInfo;
  // 暂时没有提供obs, 手动update, 有需要再改
  final _businessGroup = SysBussinessModel.empty().obs;
  final _deducts = <DeductTypeModel>[].obs;

  SysBussinessModel get businessGroup => _businessGroup.value;
  List<DeductTypeModel> get deducts => _deducts();

  Future<Object?> sendNetworkInitReq() async {
    return null;
  }

  Future<bool> updateBusinessGroup() async {
    final resp = await Api.fetchSysBusinessGroup();
    if (resp == null) return false;
    _businessGroup.value = resp;
    return true;
  }

  Future<bool> updateDeducts() async {
    final resp = await Api.fetchDeductType();
    if (resp == null) return false;
    _deducts.clear();
    _deducts.add(resp);
    return true;
  }
}
