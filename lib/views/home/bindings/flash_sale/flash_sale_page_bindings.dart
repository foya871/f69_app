import 'package:get/get.dart';

import '../../controllers/flash_sale/flash_sale_page_controller.dart';

class FlashSalePageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FlashSalePageController());
  }
}
