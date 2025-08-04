import 'package:easy_refresh/easy_refresh.dart';
import 'package:f69_app/assets/styles.dart';
import 'package:flutter/material.dart';

class _DefaultHeader extends ClassicHeader {
  _DefaultHeader({super.position})
      : super(
          dragText: "下拉刷新",
          armedText: "松开后开始刷新",
          readyText: "正在刷新",
          processedText: "刷新完成",
          processingText: "正在刷新",
          failedText: '刷新失败',
          showMessage: false,
          iconTheme: const IconThemeData(color: Colors.white70),
          textStyle: kTextStyle(Colors.white70),
          spacing: 3.0,
        );
}

class _DefaultFooter extends ClassicFooter {
  _DefaultFooter({super.position})
      : super(
          dragText: "上拉加载更多",
          armedText: "松开后开始加载",
          readyText: "正在加载...",
          processedText: "加载完成",
          processingText: "正在加载...",
          noMoreText: "没有更多了",
          failedText: '加载失败',
          noMoreIcon: null,
          spacing: 3.0,
          showMessage: false,
          iconTheme: const IconThemeData(color: Colors.white70),
          textStyle: kTextStyle(Colors.white70),
        );
}

abstract class BaseRefreshStyle {
  static Header Function() defaultHeaderBuilder = () => _DefaultHeader();
  static Header Function() locatorHeaderBuilder =
      () => _DefaultHeader(position: IndicatorPosition.locator);

  static Footer Function() defaultFooterBuilder = () => _DefaultFooter();
  static Footer Function() locatorFooterBuilder =
      () => _DefaultFooter(position: IndicatorPosition.locator);
}
