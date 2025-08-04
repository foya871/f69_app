import 'package:f69_app/views/community/controllers/community_detail_page_controller.dart';
import 'package:get/get.dart';

class CommunityDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CommunityDetailPageController());
  }
}
