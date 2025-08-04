import 'package:get/get.dart';

import '../../douyin/dou_yin_page_bindings.dart';
import '../controllers/main_controller.dart';

class MainBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(() => MainController());

    DouYinPageBindings().dependencies();
  }
}
