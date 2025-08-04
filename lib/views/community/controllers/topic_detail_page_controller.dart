import 'package:f69_app/http/api/api.dart';
import 'package:f69_app/model/community/community_topic_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TopicDetailPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  var communityTopic = CommunityTopicModel.fromJson({}).obs;
  var topic = ''.obs;
  var selectedIndex = 0.obs;
  late TabController tabController;

  @override
  void onInit() {
    super.onInit();
    if (Get.parameters.isNotEmpty) {
      topic.value = Get.parameters['name'] ?? '';
      getTopicInfo(topic.value);
    }
    tabController = TabController(length: 4, vsync: this);
    tabController.addListener(() {
      selectedIndex.value = tabController.index;
    });
  }

  @override
  void onClose() {
    tabController.removeListener(() {});
    tabController.dispose();
    super.onClose();
  }

  Future getTopicInfo(String topic) async {
    final result = await Api.getTopicInfo(
      topic: topic,
    );

    if (result != null) {
      communityTopic.value = result;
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
