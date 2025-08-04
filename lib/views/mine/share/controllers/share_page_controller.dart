import 'package:f69_app/http/api/api.dart';
import 'package:f69_app/model/mine/share_link_model.dart';
import 'package:get/get.dart';

class SharePageController extends GetxController {
  var inviteUserNum = 0.obs;
  var inviteCode = ''.obs;
  var url = ''.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    _getSharedLink();
  }

  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
  }

  Future _getSharedLink() async {
    try {
      final result = await Api.getShareLink();
      if (result is ShareRespModel) {
        inviteUserNum.value = result.inviteUserNum ?? 0;
        inviteCode.value = result.inviteCode ?? '';
        url.value = result.url ?? '';
      }
    } catch (e) {
      return null;
    }
  }
}
