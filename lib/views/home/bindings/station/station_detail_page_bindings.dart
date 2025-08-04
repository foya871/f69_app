import 'package:f69_app/views/home/controllers/station/station_detail_page_controller.dart';
import 'package:get/get.dart';

class StationDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => StationDetailPageController());
  }
}
