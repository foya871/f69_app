/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-22 16:44:51
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-09-13 18:48:54
 * @FilePath: /f69_app/lib/src/modules/search/coms/country_controller.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:get/get.dart';

class CountryController extends GetxController {
  var country = ''.obs;
  var activeIdx = 1.obs;

  final params =
      <String, dynamic>{'area': '全部', 'firstLetter': '全部', 'gender': 0}.obs;

  void changeParams(Map<String, dynamic> v) {
    params.value = v;
  }

  void changeActiveIdx(int v) {
    activeIdx.value = v;
  }

  @override
  void onInit() {
    super.onInit();
  }
}
