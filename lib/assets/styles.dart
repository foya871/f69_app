/*
 * @Author: wangdazhuang
 * @Date: 2024-08-21 14:23:37
 * @LastEditTime: 2024-10-31 17:55:47
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/assets/styles.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../generate/app_image_path.dart';

const _am = 0xff000000; // alpha max

class _Color {
  final transparent = Colors.transparent;
  final bgColor = const Color(_am | 0x110e1f);
  final lightBgColor = const Color(_am | 0x1c182d);
  final primaryPink = const Color(_am | 0xeb29c6);
  final primaryPinkOpacityBg = const Color(_am | 0xeb29c6).withOpacity(0.153);
  final blackBg = Colors.black;
  final whithBg = Colors.white;
  final bottomNavUnselected = const Color(_am | 0x8182a0);

  final blackText = Colors.black;
  final greyBlackText = const Color(_am | 0x666666);
  final whiteText = Colors.white;
  final greyWhiteText = const Color(_am | 0x999999);
  final darkYellowText = const Color(_am | 0xffbe00);
  final toastText = Colors.black;

  final appBarIconColor = Colors.white; // appbaricon颜色
  final whiteTextOpacityBg = Colors.black.withOpacity(0.4); // 白色字体的半透明背景(图片上)
  final whiteTextBg = const Color(_am | 0x494657); // 白色字体的一般背景
  final whiteDivider = Colors.white.withOpacity(0.2); // 一些divider

  final dialogBg = Colors.white;
  final bottomSheetBg = Colors.white;
  final cancelBg = const Color(_am | 0xeeeeee);

  final ratingStar = const Color(_am | 0xffa600);
  final ratingStarBg = const Color(_am | 0x97969c);

  final lightBlackMask = const Color(0x80000000); // 图片作为淡背景时的蒙版

  final lightBrown = const Color(_am | 0x2b1f2f); //  AI会员名称背景色
  final palePurple = const Color(_am | 0xcab6d3); // AI已优惠背景色
}

class _Gradient {
  Gradient get pinkToBule => const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [Color(_am | 0xff01ed), Color(_am | 0x3137ff)],
      );

  Gradient get lightToDeepPink => const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [Color(_am | 0xff42a0), Color(_am | 0xff5d54)],
      );

  Gradient get lightToDeepYellow => const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [Color(_am | 0xffb439), Color(_am | 0xe98327)],
      );

  Gradient get purpleToPink => const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [Color(_am | 0x6429eb), Color(_am | 0xeb29c6)],
      );

  DecorationImage get videoTypeBgImg => const DecorationImage(
        image: AssetImage(AppImagePath.images_icons_ic_btn_gradient),
        fit: BoxFit.fill,
      );

  ///阴影渐变色背景
  DecorationImage get bgGradientImg => const DecorationImage(
        image: AssetImage(AppImagePath.images_ic_bg_gradient),
        fit: BoxFit.fill,
      );
}

class _FontSize {
  final xxxl = 26.sp;
  final xxl = 24.sp;
  final xl = 22.sp;
  final l = 20.sp;
  final lm = 18.sp;
  final m = 16.sp;
  final sm = 14.sp;
  final s = 12.sp;
  final xs = 10.sp;
  final xxs = 8.sp;
  //
  final pageTitle = 18.sp;
  final appBarTitle = 18.sp;
}

class _BorderRaidus {
  BorderRadius get xxl => all(20.w);
  BorderRadius get xl => all(16.w);
  BorderRadius get l => all(12.w);
  BorderRadius get m => all(8.w);
  BorderRadius get s => all(6.w);
  BorderRadius get xs => all(4.w);

  BorderRadius all(double r) => BorderRadius.circular(r);
  BorderRadius top(double r) => BorderRadius.vertical(top: Radius.circular(r));
  BorderRadius bottom(double r) =>
      BorderRadius.vertical(bottom: Radius.circular(r));
  BorderRadius left(double r) =>
      BorderRadius.horizontal(left: Radius.circular(r));
  BorderRadius right(double r) =>
      BorderRadius.horizontal(right: Radius.circular(r));
  // 对角(上) 左下-右上
  BorderRadius diagonalUp(double r) => BorderRadius.only(
      bottomLeft: Radius.circular(r), topRight: Radius.circular(r));
  // 对角(下) 左上-右下
  BorderRadius diagonalDown(double r) => BorderRadius.only(
      topLeft: Radius.circular(r), bottomRight: Radius.circular(r));

  BorderRadius get toast => BorderRadius.circular(12.r);

  BorderRadius get mTop => BorderRadius.vertical(top: Radius.circular(8.r));
  BorderRadius get xsLeft => left(4.w);
  // 对角 左下-右上
  BorderRadius get mDiagonalRight => BorderRadius.only(
      topRight: Radius.circular(8.r), bottomLeft: Radius.circular(8.r));
}

class _Radius {
  Radius get l => Radius.circular(12.r);
  Radius get m => Radius.circular(8.r);
  Radius get s => Radius.circular(6.r);
  Radius get xs => Radius.circular(4.r);
}

class _Shadow {
  BoxShadow whiteShadow = BoxShadow(
    color: Colors.white,
    offset: Offset(0, 0.02.w),
    blurRadius: 16.0.r,
    spreadRadius: 0.02.r,
  );
}

abstract class Styles {
  Styles._();

  static final color = _Color();
  static final fontSize = _FontSize();
  static final gradient = _Gradient();
  static final borderRaidus = _BorderRaidus();
  static final borderRadius = _BorderRaidus();
  static final radius = _Radius();
  static final shadow = _Shadow();
}

kTextStyle(
  Color color, {
  double? fontsize,
  FontWeight? weight,
}) {
  return TextStyle(color: color, fontSize: fontsize, fontWeight: weight);
}
