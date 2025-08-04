/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:14:24
 * @LastEditTime: 2025-06-21 14:22:17
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/main.dart
 */
import 'package:f69_app/app.dart';
import 'package:f69_app/app_prepare.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kProfileMode;
import 'package:media_kit/media_kit.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'firebase_options.dart';

void main() async {
  MediaKit.ensureInitialized();
  if (defaultTargetPlatform == TargetPlatform.android && kProfileMode) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }
  await AppPrepare.init();
  await WakelockPlus.enable();
  runApp(const ProviderScope(child: MainApp()));
}
