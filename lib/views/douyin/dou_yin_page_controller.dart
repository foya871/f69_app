import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DouYinPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  static final tabs = [
    '热门',
    '发现',
  ];
  static const tabIndexHot = 0;
  static const tabIndexDiscover = 1;

  late final TabController tabController;

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(
      length: tabs.length,
      vsync: this,
      initialIndex: tabIndexHot,
    );
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
