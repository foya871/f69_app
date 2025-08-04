/*
 * @Author: wangdazhuang
 * @Date: 2024-09-12 10:13:12
 * @LastEditTime: 2025-06-21 15:00:49
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/views/main/controllers/main_controller.dart
 */
import 'package:f69_app/services/user_service.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:get/get.dart';

import '../../../components/announcement/announcement.dart';
import '../../../http/api/api.dart';
import '../../../routes/routes.dart';
import '../../../services/storage_service.dart';

class MainController extends GetxController {
  static const mineIndex = 5;

  final currentIndex = 0.obs;

  void changeMainTabIndex(int i) {
    if (i != currentIndex.value) {
      currentIndex.value = i;
      if (i == mineIndex) {
        Get.find<UserService>().updateAll();
      }
    }
  }

  ///存储在线客服地址
  void _fetchOnLineApi() async {
    final result = await Api.fetchOnLineService();
    if (result != null) {
      final url = result.url ?? '';
      if (url.isNotEmpty) {
        Get.find<StorageService>().setOneLineApI(url);
      }
    }
  }

  @override
  void onInit() {
    showAllEntranceAds();
    _fetchOnLineApi();
    Api.fetchAILink();
    super.onInit();
  }
}
