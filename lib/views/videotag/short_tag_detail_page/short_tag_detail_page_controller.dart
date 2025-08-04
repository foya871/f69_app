import 'package:f69_app/components/base_refresh/base_refresh_data_keeper.dart';
import 'package:f69_app/components/base_refresh/base_refresh_tab_controller.dart';
import 'package:f69_app/components/base_refresh/base_refresh_tab_key.dart';
import 'package:f69_app/http/api/api.dart';
import 'package:f69_app/utils/utils.dart';
import 'package:get/get.dart';

const _pageSize = 30;
const _useObs = true;

class _DataKeeper extends BaseRefreshDataKeeperWithERController {
  final String tagsTitles;
  final int sortType;
  _DataKeeper({required this.tagsTitles, required this.sortType});

  @override
  bool get useObs => _useObs;

  @override
  Future<List?> dataFetcher(int page, {required bool isRefresh}) =>
      Api.getShortVideoByTags(
        tagsTitles: [tagsTitles],
        page: page,
        pageSize: _pageSize,
      );

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}

class ShortTagDetailPageController extends BaseRefreshDefaultTabController {
  final tabs = ['最新上架', '最多观看', '最多收藏'];
  static const tabIndexLatest = 0;
  static const tabIndexMostPlayed = 1;
  static const tabIndexMostFav = 2;

  late final String tagsTitles;

  int _getSortType(int index) => switch (index) {
        tabIndexMostPlayed => 2,
        tabIndexMostFav => 3,
        _ => 1,
      };

  @override
  BaseRefreshDataKeeperWithERController initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    return _DataKeeper(
      tagsTitles: tagsTitles,
      sortType: _getSortType(key.index),
    );
  }

  @override
  void onInit() {
    tagsTitles = Utils.asType<String>(Get.arguments)!;
    super.onInit();
  }
}
