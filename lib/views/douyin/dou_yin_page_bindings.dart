import 'package:get/get.dart';

import 'discover/dou_yin_discover_bindings.dart';
import 'dou_yin_page_controller.dart';
import 'short_video_player/short_video_player_page_bindings.dart';

class DouYinPageBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DouYinPageController());
    ShortVideoPlayerPageBindings().dependencies();
    DouYinDiscvoerBindings().dependencies();
  }
}
