import 'package:get/get.dart';

import '../../controllers/flash_sale/flash_sale_detail_page_controller.dart';

class FlashSaleDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FlashSaleDetailPageController());
  }
}
