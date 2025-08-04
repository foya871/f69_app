import 'package:easy_refresh/easy_refresh.dart';
import 'package:f69_app/model/home/home_models.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../components/base_refresh/base_refresh_share_tab_controller.dart';
import '../../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../../http/api/api.dart';
import '../../../../model/theme/theme_models.dart';
import '../../../../model/video_base_model.dart';
import '../../../../utils/consts.dart';
import '../../../../utils/enum.dart';
import 'home_tab_base_controller.dart';

const _themePage = Consts.pageFirst;
const _themePageSize = 30;
const _pageSize = 30;
const _userObs = true;

class _DataKeeper
    extends BaseRefreshDataKeeperWithScrollOffset<VideoBaseModel> {
  final HomeClassifyModel classisfy;
  final BaseRefreshTabIndexKey tabKey;

  _DataKeeper({
    required this.classisfy,
    required this.tabKey,
  });

  @override
  bool get useObs => _userObs;

  int? _getSortTypeByIndex(int index) {
    return switch (index) {
      HomeTabVideosWithSortController.sortTabLatestIndex =>
        VideoSortTypeEnum.latest,
      HomeTabVideosWithSortController.sortTabMostPlayedIndex =>
        VideoSortTypeEnum.mostPlayed,
      HomeTabVideosWithSortController.sortTabMostLikeIndex =>
        VideoSortTypeEnum.mostLiked,
      HomeTabVideosWithSortController.sortTabYanXuanIndex =>
        VideoSortTypeEnum.yanXuan,
      _ => null,
    };
  }

  @override
  bool noMoreChecker(List<VideoBaseModel> resp) => resp.length < _pageSize;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    final sortType = _getSortTypeByIndex(tabKey.index);
    if (sortType == null) return null;
    return Api.fetchVideosByClassifyId(
      classifyId: classisfy.classifyId,
      page: page,
      pageSize: _pageSize,
      sortType: sortType,
      videoMark: classisfy.videoMark,
    );
  }
}

abstract class HomeTabVideosWithSortController
    extends HomeTabBaseShareTabContorller
    with GetSingleTickerProviderStateMixin {
  static const sortTabs = ['热门', '最新', '点赞', '严选'];
  static const sortTabMostPlayedIndex = 0;
  static const sortTabLatestIndex = 1;
  static const sortTabMostLikeIndex = 2;
  static const sortTabYanXuanIndex = 3;

  HomeTabVideosWithSortController({required super.classify});

  //
  late TabController tabController;

  final themes = <ThemeModel>[].obs;
  final smallLayout = false.obs;

  @override
  BaseRefreshDataKeeperWithScrollOffset initDataKeeper(
      BaseRefreshTabKey tabKey) {
    return _DataKeeper(
      classisfy: classify,
      tabKey: tabKey as BaseRefreshTabIndexKey,
    );
  }

  @override
  Future<IndicatorResult> onRefresh([bool checkNoMore = false]) async {
    final themeFuture = Api.fetchThemesByClassifyId(
      classifyId: classify.classifyId,
      page: _themePage,
      pageSize: _themePageSize,
    );
    final videoFuture = super.onRefresh(checkNoMore);
    final themes = await themeFuture;
    if (themes != null) {
      this.themes.value = themes;
    }
    return await videoFuture;
  }

  void onToogleLayout() => smallLayout.value = !smallLayout.value;

  @override
  bool get useObs => _userObs;

  @override
  void onInit() {
    tabController =
        TabController(length: sortTabs.length, vsync: this, initialIndex: 1);
    tabController.addListener(() {
      if (tabController.indexIsChanging) return;
      onTabChange(BaseRefreshTabIndexKey(tabController.index));
    });

    currentTabKey = BaseRefreshTabIndexKey(tabController.index);
    super.onInit();
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
