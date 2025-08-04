import 'package:f69_app/views/community/controllers/topic_detail_page_controller.dart';
import 'package:get/get.dart';

class TopicDetailPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.create<TopicDetailPageController>(() => TopicDetailPageController());
  }
}
