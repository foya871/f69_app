import 'package:f69_app/views/home/controllers/jhs/jhs_page_controller.dart';
import 'package:get/get.dart';

class JhsPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => JhsPageController());
  }
}
