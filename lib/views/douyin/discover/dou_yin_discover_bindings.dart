import 'package:get/get.dart';

import 'dou_yin_discover_controlller.dart';

class DouYinDiscvoerBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DouYinDiscoverControlller());
  }
}
