import 'package:f69_app/views/mine/vip/controllers/vip_page_controller.dart';
import 'package:get/get.dart';

class VipPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => VipPageController(),
    );
  }
}
