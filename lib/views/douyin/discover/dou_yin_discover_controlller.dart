import 'package:f69_app/model/home/home_models.dart';
import 'package:get/get.dart';

import '../../../components/base_refresh/base_refresh_data_keeper.dart';
import '../../../components/base_refresh/base_refresh_tab_controller.dart';
import '../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../http/api/api.dart';
import '../../../model/video_base_model.dart';

const _useObs = true;
const _pageSize = 60;

class _DataKeeper
    extends BaseRefreshDataKeeperWithERController<VideoBaseModel> {
  final HomeClassifyModel classify;

  _DataKeeper(this.classify);

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
          {required bool isRefresh}) =>
      Api.fetchVideosByClassifyId(
        page: page,
        pageSize: _pageSize,
        classifyId: classify.classifyId,
        videoMark: classify.videoMark,
      );

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}

class DouYinDiscoverControlller extends BaseRefreshTabController
    with StateMixin<void> {
  final tabs = <HomeClassifyModel>[];

  @override
  bool get useObs => _useObs;

  @override
  BaseRefreshDataKeeperWithERController initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    return _DataKeeper(tabs[key.index]);
  }

  Future<void> fetchTags() async {
    change(null, status: RxStatus.loading());
    final classify = await Api.fetchShortVideoClassifyList();
    if (classify == null || classify.isEmpty) {
      change(null, status: RxStatus.error());
    } else {
      tabs.assignAll(classify);
      change(null, status: RxStatus.success());
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchTags();
  }
}
