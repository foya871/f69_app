import 'package:f69_app/http/api/api.dart';
import 'package:f69_app/model/community/community_topic_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommunityPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  var topics = <CommunityTopicModel>[].obs;
  var selectedIndex = 0.obs;
  late TabController tabController = TabController(length: 4, vsync: this);

  @override
  void onInit() {
    getHotTopic();
    super.onInit();
    tabController.addListener(() {
      selectedIndex.value = tabController.index;
      setTabIndex(selectedIndex.value);
    });
  }

  @override
  void onClose() {
    tabController.removeListener(() {});
    tabController.dispose();
    super.onClose();
  }

  Future getHotTopic() async {
    final result = await Api.getHotTopic(
      pageSize: 9,
    );

    if (result != null) {
      topics.value = result;
    }
  }

  Future setSelectedIndex(int index) async {
    selectedIndex.value = index;
    setTabIndex(index);
  }

  void setTabIndex(int index) {
    tabController.animateTo(index);
  }
}
