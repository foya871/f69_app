/*
 * @Author: wangdazhuang
 * @Date: 2024-08-26 11:32:38
 * @LastEditTime: 2024-10-31 16:18:17
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/components/easy_toast.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

abstract class EasyToast {
  EasyToast._();
  static void show(String text) {
    SmartDialog.showToast(text,
        alignment: Alignment.center,
        displayTime: const Duration(milliseconds: 1500));
  }
}
