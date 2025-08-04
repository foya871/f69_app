/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-16 16:33:01
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-21 15:01:27
 * @FilePath: /f69_app/lib/services/storage_service.dart
 */
import 'dart:async';

import 'package:f69_app/model/advertisements/ad_resp_model.dart';
import 'package:f69_app/model/user/user_info_model.dart';
import 'package:f69_app/utils/consts.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

enum StorageKey {
  ///在线客服
  oneLineAddress('oneLineAddress'),
  deviceInfo('deviceInfo'),
  //上次成功的域名
  lastSuccessDomain('last_success_domain'),
  deviceId('deviceId'),
  token('token'),
  imageDomain('imageDomain'),
  aiLink('aiLink'),
  //搜索记录
  history('history'),

  //域名列表
  domains('domains'),

  //我的页面 是否第一次
  isMineFirst('isMineFirst'),

  //资源搜索记录
  resourceSearchHistory('resourceSearchHistory'),

  //广告
  advertisement('advertisement'),
  //用户信息
  userInfo('userInfo'),

  //
  shortSettingPlaySpeed('shortSettingPlaySpeed'),
  shortSettingAutoNext('shortSettingAutoNext'),
  ;

  const StorageKey(this.name);

  final String name;

  @override
  String toString() => name;
}

class StorageService extends GetxService {
  late final Box _box;

  Future<bool> deleteBox(String boxName) async {
    try {
      await Hive.deleteBoxFromDisk(boxName);
      return true; // 删除成功
    } catch (e) {
      return false; // 删除失败
    }
  }

  /// 初始化 StorageService 工具类, 并返回类实例
  Future<StorageService> init() async {
    await Hive.initFlutter();

    _box = await Hive.openBox(
      Consts.generalBoxName,
      encryptionCipher: HiveAesCipher(Consts.generalBoxKey),
    );

    return this;
  }

  ValueListenable<Box> listenable(List<StorageKey>? keys) =>
      _box.listenable(keys: keys?.map((e) => e.name).toList());

  StreamSubscription<BoxEvent> listen(
          StorageKey key, ValueCallback<BoxEvent> onData) =>
      _box.watch(key: key.name).listen(onData);

  T? _read<T>(StorageKey key) => _box.get(key.name);

  Future<void> _write<T>(StorageKey key, T value) => _box.put(key.name, value);

  Future<void> _writeIfNotEqual<T>(StorageKey key, T value,
      {bool Function(T? current)? equal}) async {
    final current = _read(key);
    if (current != null) {
      if (equal != null) {
        if (equal(current)) return;
      } else {
        if (value == current) return;
      }
    }
    return _write(key, value);
  }

  Future<void> _delete(StorageKey key) => _box.delete(key.name);

  // deviceId
  String? get deviceId => _read(StorageKey.deviceId);

  Future<void> setDeviceId(String v) => _write(StorageKey.deviceId, v);

  // token
  String? get token => _read(StorageKey.token);

  Future<void> setToken(String v) => _write(StorageKey.token, v);

  Future<void> deleteToken() => _delete(StorageKey.token);

// 图片域名
  String? get imgDomain => _read(StorageKey.imageDomain);

  Future<void> updateImgDomain(String v) => _write(StorageKey.imageDomain, v);

  Future<void> deleteImageDomain() => _delete(StorageKey.imageDomain);

  // ai域名
  String? get aiLink => _read(StorageKey.aiLink);
  Future<void> updateAiLink(String v) => _write(StorageKey.aiLink, v);

  ///ad
  dynamic get advertisement => _read(StorageKey.advertisement);

  Future<void> setAdvertisement(AdRspModel v) async {
    await _write(StorageKey.advertisement, v.toJson());
  }

  dynamic get userInfo => _read(StorageKey.userInfo);

  Future<void> saveUserInfo(UserInfo v) async {
    final domain = v.imgDomain ?? '';
    final token = v.token ?? '';
    //保存图片域名
    if (domain.isNotEmpty) {
      updateImgDomain(v.imgDomain ?? '');
    }
    //保存token
    if (token.isNotEmpty) {
      setToken(token);
    }

    await _write(StorageKey.userInfo, v.toJson());
  }

  //history
  List<String> get history => _read(StorageKey.history) ?? [];

  Future<void> setHistory(String v) async {
    if (!history.contains(v)) {
      history.insert(0, v);
    }
    await _write(StorageKey.history, history);
  }

  Future<void> deleteHistory() => _delete(StorageKey.history);

  //域名列表domains
  List<String> get imageDomains => _read(StorageKey.domains) ?? [];

  Future<void> saveImgDomains(List<String> v) async {
    await _write(StorageKey.domains, v);
  }

  //域名列表domains
  String get getLastSuccessDomain => _read(StorageKey.lastSuccessDomain) ?? "";

  Future<void> setLastSuccessDomain(String v) =>
      _write(StorageKey.lastSuccessDomain, v);

  /// 资源搜索记录
  List<String> get resourceSearchHistory =>
      _read(StorageKey.resourceSearchHistory) ?? [];

  /// 资源搜索记录
  Future<void> setResourceSearchHistory(String v) async {
    if (!resourceSearchHistory.contains(v)) {
      resourceSearchHistory.insert(0, v);
    }
    await _write(StorageKey.resourceSearchHistory, resourceSearchHistory);
  }

  /// 资源搜索记录
  Future<void> deleteResourceSearchHistory() =>
      _delete(StorageKey.resourceSearchHistory);

  ///我的页面是否第一次的字段
  bool get isMineFirst => _read(StorageKey.isMineFirst) ?? false;

  Future<void> saveMineFirst(bool v) async {
    await _write(StorageKey.isMineFirst, v);
  }

// deviceInfo
  String? get deviceInfo => _read(StorageKey.deviceInfo);

  Future<void> updateDeviceInfo(String v) => _write(StorageKey.deviceInfo, v);

// 在线客服
  String? get onlineAPI => _read(StorageKey.oneLineAddress);
  Future<void> setOneLineApI(String v) => _write(StorageKey.oneLineAddress, v);

  Future<void> setShortSettings({
    double? playSpeed,
    bool? autoNext,
    bool? isInquiry,
  }) async {
    if (playSpeed != null) {
      await _writeIfNotEqual(StorageKey.shortSettingPlaySpeed, playSpeed);
    }
    if (autoNext != null) {
      await _writeIfNotEqual(StorageKey.shortSettingAutoNext, autoNext);
    }
  }

  double get shortSettingPlaySpeed =>
      _read(StorageKey.shortSettingPlaySpeed) ?? 1.0;

  bool get shortSettingAutoNext =>
      _read(StorageKey.shortSettingAutoNext) ?? false;
}
