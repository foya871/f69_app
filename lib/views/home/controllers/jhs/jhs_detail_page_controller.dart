import 'package:easy_refresh/easy_refresh.dart';
import 'package:f69_app/components/base_refresh/base_refresh_simple_controller.dart';
import 'package:get/get.dart';

import '../../../../components/popup/dialog/future_loading_dialog.dart';
import '../../../../http/api/api.dart';
import '../../../../http/service/api_code.dart';
import '../../../../model/jhs/jhs_models.dart';
import '../../../../model/video_base_model.dart';
import '../../../../services/user_service.dart';

const _pageSize = 20;

class JhsDetailPageController
    extends BaseRefreshSimpleController<VideoBaseModel> {
  int? _collectionId;

  final collection = JhsCollectionModel.empty().obs;
  final hasBuy = false.obs;

  @override
  bool get useObs => true;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    if (_collectionId == null) {
      return Future.value(null);
    }
    return Api.fetchJhsVideosByCollectionId(
      collectionId: _collectionId!,
      page: page,
      pageSize: _pageSize,
    );
  }

  @override
  bool noMoreChecker(List<VideoBaseModel> resp) => resp.length < _pageSize;

  @override
  Future<IndicatorResult> onRefresh([bool checkNoMore = false]) async {
    final collectionFuture = Api.fetchJhsCollectionById(_collectionId!);
    final refreshFuture = super.onRefresh(checkNoMore);
    final collection = await collectionFuture;
    if (collection == null) {
      return IndicatorResult.fail;
    }
    this.collection.value = collection;
    return refreshFuture;
  }

  void onBuy() async {
    final userService = Get.find<UserService>();
    if (!userService.checkGold(collection.value.price)) {
      ApiCode.defaultGoldLackHandler();
      return;
    }
    if (_collectionId == null) return;
    final resp = await FutureLoadingDialog(Api.buyJhsCollection(_collectionId!))
        .showUnsafe();
    ApiCode.handle(
      resp,
      successToast: '购买成功',
      onSuccess: () => hasBuy.value = true,
    );
  }

  @override
  void onInit() {
    _collectionId = int.tryParse(Get.parameters['id'] ?? '');
    super.onInit();
  }
}
