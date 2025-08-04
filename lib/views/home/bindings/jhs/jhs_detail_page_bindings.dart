import 'package:f69_app/views/home/controllers/jhs/jhs_detail_page_controller.dart';
import 'package:get/get.dart';

class JhsDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => JhsDetailPageController());
  }
}
