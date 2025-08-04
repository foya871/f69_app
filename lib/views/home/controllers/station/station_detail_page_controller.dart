import '../../../../components/base_refresh/base_refresh_data_keeper.dart';
import '../../../../components/base_refresh/base_refresh_tab_controller.dart';
import '../../../../components/base_refresh/base_refresh_tab_key.dart';
import 'package:get/get.dart';
import 'package:tuple/tuple.dart';

import '../../../../http/api/api.dart';
import '../../../../utils/enum.dart';

const _pageSize = 16;

bool _userObs = true;

class _DataKeeper extends BaseRefreshDataKeeperWithERController {
  final int? stationId;
  final BaseRefreshTabIndexKey tabKey;
  _DataKeeper({required this.stationId, required this.tabKey});

  @override
  bool get useObs => _userObs;

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;

  @override
  Future<List?> dataFetcher(int page, {required bool isRefresh}) async {
    if (stationId == null) return null;
    final sortType = StationDetailPageController.getSortType(tabKey.index);
    return Api.fetchVideosMoreByStationId(
      stationId: stationId!,
      sortType: sortType,
      page: page,
      pageSize: _pageSize,
    );
  }
}

class StationDetailPageController extends BaseRefreshDefaultTabController {
  static const sortTypeTabs = [
    Tuple2('最近更新', VideoSortTypeEnum.latest),
    Tuple2('热播榜', VideoSortTypeEnum.mostPlayed),
    Tuple2('好评榜', VideoSortTypeEnum.mostLiked),
  ];
  static const latestIndex = 0;
  static const mostPlayedIndex = 1;
  static const mostLikedIndex = 2;
  static VideoSortType getSortType(int index) => sortTypeTabs[index].item2;

  ///
  int? _stationId;
  final stationName = ''.obs;

  @override
  bool get useObs => _userObs;

  @override
  BaseRefreshDataKeeperWithERController initDataKeeper(
      BaseRefreshTabKey tabKey) {
    return _DataKeeper(
      stationId: _stationId,
      tabKey: tabKey as BaseRefreshTabIndexKey,
    );
  }

  Future<void> _fetchStationInfo() async {
    if (_stationId == null) return;
    final info = await Api.fetchStationInfo(_stationId!);
    if (info == null) return;
    stationName.value = info.stationName;
  }

  @override
  void onInit() {
    _stationId = int.tryParse(Get.parameters['id'] ?? '');

    _fetchStationInfo();

    super.onInit();
  }
}
