import 'package:get/get.dart';

import 'short_tag_detail_page_controller.dart';

class ShortTagDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(ShortTagDetailPageController());
  }
}
