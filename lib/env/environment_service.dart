/*
 * @Author: wangdazhuang
 * @Date: 2024-08-01 17:22:04
 * @LastEditTime: 2025-06-21 14:22:46
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/env/environment_service.dart
 */

import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

abstract class Environment {
  static get _useDevApi => kDebugMode;

  static List<String> get _proLines => [
        "https://jhfkdnov21vfd.bghnblqmpe.work",
        "https://jhfkdnov21vfd.uxbvqlkzqt.work",
        "https://jhfkdnov21vfd.cbhcydjpdf.work:51999",
        getRandomFanDomain('*.woaygzealw.work'),
      ];

  ///测试环境 别删哈
  static List<String> get _testLines => ["http://118.107.45.22:9668"];

  static List<String> get apiList {
    if (_useDevApi) {
      return [
        // ..._testLines,
        ..._proLines,
      ];
    } else {
      return [
        ..._proLines,
      ];
    }
  }

  ///选线成功 web平台默认true
  static bool get apiLinesOk => GetPlatform.isWeb || androidiOSAPI.isNotEmpty;

  static List<String> get backupApisJsonURL {
    if (_useDevApi) {
      return [];
    } else {
      return [
        "https://d1r1vv8zvbqvut.cloudfront.net/69sp.json",
        "https://d11v5p3dlsqbi3.cloudfront.net/69sp.json",
      ];
    }
  }

  static String get backupOfficialEmail => '91zhongkou@gmail.com';

  static String get backupOfficialAddressJson =>
      "https://drikj7343ari7.cloudfront.net/69sp_ldy.json";

  static String getRandomFanDomain(String fanDomain) {
    String domain = fanDomain;
    // 随机生成 3 到 5 位的小写字母
    final Random random = Random();
    final int length = random.nextInt(3) + 3;
    const String chars = 'abcdefghijklmnopqrstuvwxyz';
    // 生成随机小写字母字符串
    String randomString = List.generate(length, (index) {
      return chars[random.nextInt(chars.length)];
    }).join();

    // 将随机生成的字母字符串拼接到域名后
    String newDomain = "https://$randomString.${domain.substring(2)}";

    return newDomain;
  }

  static String androidiOSAPI = '';
  static String get kbaseAPI {
    String address = '';
    if (kIsWeb) {
      if (kDebugMode) {
        address = 'http://localhost:5266';
        const addressEnv = String.fromEnvironment('__WEB_PROXY_ADDRESS__');
        if (addressEnv.isNotEmpty) {
          address = addressEnv;
        }
      }
    }
    return kIsWeb ? '$address/api/' : androidiOSAPI;
  }

  static String buildAuthPlayUrlString({String? videoUrl, String? authKey}) =>
      '${kbaseAPI}m3u8/decode/authPath?path=${videoUrl ?? ''}&auth_key=${authKey ?? ''}';

  static Uri? tryBuildAuthPlayUrl({String? videoUrl, String? authKey}) =>
      Uri.tryParse(
          buildAuthPlayUrlString(videoUrl: videoUrl, authKey: authKey));

  static Uri buildAuthPlayUrl({String? videoUrl, String? authKey}) =>
      Uri.parse(buildAuthPlayUrlString(videoUrl: videoUrl, authKey: authKey));
}
