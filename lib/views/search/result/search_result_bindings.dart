/*
 * @Author: wangdazhuang
 * @Date: 2024-08-20 16:11:39
 * @LastEditTime: 2024-08-22 09:42:49
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /f69_app/lib/src/modules/search/search_result_bindings.dart
 */

import 'package:f69_app/views/search/search_controller.dart';
import 'package:get/get.dart';

class SearchResultBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SearchPageController>(() => SearchPageController());
  }
}
