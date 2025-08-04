/*
 * @Author: wangdazhuang
 * @Date: 2024-08-16 16:31:13
 * @LastEditTime: 2024-10-31 16:43:59
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/utils/logger.dart
 */
import 'package:flutter/foundation.dart';
import 'package:logger/web.dart';

final logger = Logger(
  level: kDebugMode ? Level.debug : Level.warning,
  printer: PrettyPrinter(
    colors: false,
    printEmojis: false,
    levelEmojis: null,
    methodCount: 0,
    lineLength: 300,
  ),
);
