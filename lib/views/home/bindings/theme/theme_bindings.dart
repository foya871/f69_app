import 'package:f69_app/views/home/controllers/theme/theme_page_controller.dart';
import 'package:get/get.dart';

class ThemeBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ThemePageController());
  }
}
