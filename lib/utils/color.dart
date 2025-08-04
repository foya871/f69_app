// ignore_for_file: non_constant_identifier_names, constant_identifier_names

/*
 * @Author: wangdazhuang
 * @Date: 2024-07-16 14:09:53
 * @LastEditTime: 2024-08-15 19:19:34
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/utils/color.dart
 */
import 'dart:math';

import 'package:flutter/material.dart';

class COLOR {
  COLOR._();

  /// 4位 COLOR.hexColor("#999")
  /// 7位 COLOR.hexCOlor('#2e233e')
  static Color hexColor(String hexString) {
    final buffer = StringBuffer();
    //#fff
    bool isFour = hexString.length == 4;
    if (hexString.length == 6 || hexString.length == 7 || isFour) {
      buffer.write('ff');
    }
    buffer.write(hexString.replaceFirst('#', ''));
    if (isFour) {
      buffer.write(hexString.substring(1));
    }
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  ///随机颜色
  static Color randomColor() {
    return Color.fromRGBO(Random().nextInt(256), Random().nextInt(256),
        Random().nextInt(256), 1.0);
  }

  static const aiPrimary = Color(0xffeb29c6);
  static const themeSelectedColor = Color(0xffeb29c6);
  static const playerThemColor = white;
  static const primaryText = white;

  static const black = Colors.black;
  static const themBgColor = Color(0xff110e1f);
  static const white = Colors.white;
  static const white60 = Color(0x99FFFFFF);
  static const white80 = Color(0xccFFFFFF);
  static const white90 = Color(0xe6FFFFFF);
  static const white70 = Color(0xB3FFFFFF);
  static const white50 = Color(0x80FFFFFF);
  static const white10 = Color(0x1AFFFFFF);
  static const transparent = Color(0x00000000);
  static const color_cecece = Color(0xffcecece);
  static const color_eb29c6 = Color(0xffeb29c6);
  static const color_1c182d = Color(0xff1c182d);
  static const color_333333 = Color(0xff333333);
  static const color_666666 = Color(0xff666666);
  static const color_eeeeee = Color(0xffeeeeee);
  static const color_828282 = Color(0xff828282);
  static const color_999999 = Color(0xff999999);
  static const color_b940ff = Color(0xffB940ff);
  static const color_ff9000 = Color(0xffff9000);
  static const color_212121 = Color(0xff212121);
  static const color_e6e6e6 = Color(0xffe6e6e6);
  static const color_e5e5e5 = Color(0xffe5e5e5);
  static const color_9b9b9b = Color(0xff9b9b9b);
  static const color_110e1f = Color(0xff110e1f);
  static const color_EEEEEE = Color(0xffEEEEEE);
  static const color_f50d4b = Color(0xfff50d4b);
  static const color_13141F = Color(0xff13141F);
  static const color_1F7CFF = Color(0xff1F7CFF);
  static const color_2B2C36 = Color(0xff2b2c36);
}
