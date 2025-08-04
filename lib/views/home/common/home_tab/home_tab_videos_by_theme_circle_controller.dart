import 'package:easy_refresh/easy_refresh.dart';
import 'package:f69_app/utils/consts.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:f69_app/utils/utils.dart';
import 'package:get/get.dart';

import '../../../../components/base_refresh/base_refresh_share_tab_controller.dart';
import '../../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../../http/api/api.dart';
import '../../../../model/theme/theme_models.dart';
import '../../../../model/video_base_model.dart';
import 'home_tab_base_controller.dart';

const _userObs = true;
const _pageSize = 20;
const _themePage = Consts.pageFirst;
const _themePageSize = Consts.pageSizeMax;
const _emptyThemesIdentifier = '';

class _TabData extends BaseRefreshDataKeeperWithScrollOffset<VideoBaseModel> {
  final int themeId;
  final VideoMarkType videoMark;
  final BaseRefreshTabIndexKey tabKey;
  _TabData({
    required this.tabKey,
    required this.themeId,
    required this.videoMark,
  });

  @override
  bool get useObs => _userObs;

  @override
  bool noMoreChecker(List<VideoBaseModel> resp) => resp.length < _pageSize;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchVideosByThemeId(
      themeId: themeId,
      page: page,
      pageSize: _pageSize,
      videoMark: videoMark,
    );
  }
}

class HomeTabVideosByThemeCircleController
    extends HomeTabBaseShareTabContorller {
  HomeTabVideosByThemeCircleController({required super.classify});

  final themes = <ThemeModel>[].obs;
  String _themesIdentifier = _emptyThemesIdentifier;

  @override
  BaseRefreshDataKeeperWithScrollOffset initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    final theme = themes[key.index];
    return _TabData(
      tabKey: key,
      themeId: theme.themeId,
      videoMark: classify.videoMark,
    );
  }

  @override
  bool get useObs => _userObs;

  String _calculateThemesIdentifier(List<ThemeModel> themes) {
    if (themes.isEmpty) return _emptyThemesIdentifier;
    final sb = StringBuffer();
    for (final e in themes) {
      sb.write(e.themeId);
    }
    final s = sb.toString();
    return Utils.md5String(s);
  }

  @override
  Future<IndicatorResult> onRefresh([bool checkNoMore = false]) async {
    final newThemes = await Api.fetchThemesByClassifyId(
      classifyId: classify.classifyId,
      page: _themePage,
      pageSize: _themePageSize,
    );
    if (newThemes == null) {
      return IndicatorResult.fail;
    }

    final identifier = _calculateThemesIdentifier(newThemes);
    if (identifier != _themesIdentifier) {
      _themesIdentifier = identifier;
      // !!!
      // 本次的themes改变了, 那么认为tab改变，清空所有数据
      // 清空所有dataKeeper
      clearAllDataKeeper();
      // 重新设置当前tab
      currentTabKey = BaseRefreshTabIndexKey(0);
    } else {
      // 本次themes没变，维持选中index
      if (!currentTabKeyInited) {
        currentTabKey = BaseRefreshTabIndexKey(0);
      }
    }

    themes.value = newThemes;

    if (themes.isEmpty) return IndicatorResult.success;

    return await super.onRefresh(checkNoMore);
  }

  void onTapTheme(int index) {
    onTabChange(BaseRefreshTabIndexKey(index));
  }
}
