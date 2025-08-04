import 'package:f69_app/views/home/controllers/purchases/my_purchase_page_controller.dart';
import 'package:get/get.dart';

class MyPurchasePageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MyPurchasePageController());
  }
}
