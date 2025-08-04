import 'package:easy_refresh/easy_refresh.dart';
import '../../../../components/base_refresh/base_refresh_controller.dart';
import '../../../../http/api/api.dart';
import '../../../../model/flashsale/flash_sale_models.dart';
import '../../../../utils/enum.dart';
import 'package:get/get.dart';

class FlashSalePageController extends BaseRefreshController {
  final sessionList = <FlashSaleSessionModel>[].obs;
  final currSelectedSessionId = 0.obs;

  @override
  Future<IndicatorResult> onRefresh() async {
    final resp = await Api.fetchFlashSaleSessionList();
    if (resp == null) {
      return IndicatorResult.fail;
    }

    final ongoing = resp.firstWhereOrNull((e) => e.isOngoing);
    final finished = resp.firstWhereOrNull((e) => e.isFinished);
    final newList = <FlashSaleSessionModel>[];

    if (ongoing != null) newList.add(ongoing);
    if (finished != null) newList.add(finished);

    sessionList.value = newList;
    _reselectCurrentSessionId();

    return IndicatorResult.success;
  }

  void _reselectCurrentSessionId() {
    // 设置当前id
    bool select = true;
    if (currSelectedSessionId.value != 0) {
      final exists = sessionList.firstWhereOrNull(
              (e) => e.sessionId == currSelectedSessionId.value) !=
          null;
      // 当前选择的再本次刷新中还存在，那么这次不改，依然保持选中
      if (exists) {
        select = false;
      }
    }
    if (select) {
      final ongoing = sessionList.firstWhereOrNull((e) => e.isOngoing);
      final finished = sessionList.firstWhereOrNull((e) => e.isFinished);
      if (ongoing != null) {
        currSelectedSessionId.value = ongoing.sessionId;
      } else if (finished != null) {
        currSelectedSessionId.value = finished.sessionId;
      } else {
        currSelectedSessionId.value = 0;
      }
    }
  }

  bool isSelected(FlashSaleSessionModel session) =>
      session.sessionId == currSelectedSessionId.value;

  void onChangeSelected(int sessionId) {
    if (sessionList.length < 2) {
      //  只有一个不让点
      return;
    }
    currSelectedSessionId.value = sessionId;
  }

  FlashSaleSessionModel? get ongoingSession {
    return sessionList.firstWhereOrNull(
      (e) => e.status == FlashSaleStatusEnum.ongoing,
    );
  }

  FlashSaleSessionModel? get finishedSession {
    return sessionList.firstWhereOrNull(
      (e) => e.status == FlashSaleStatusEnum.finished,
    );
  }

  FlashSaleSessionModel? get selectedSession {
    return sessionList.firstWhereOrNull(
      (e) => e.sessionId == currSelectedSessionId.value,
    );
  }
}
