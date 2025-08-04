import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';

import '../../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../http/api/api.dart';
import '../../../../model/video_base_model.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/utils.dart';

const _pageSize = 20;

class ThemePageController extends BaseRefreshSimpleController<VideoBaseModel> {
  late final int _themeId;
  late final VideoMarkType _videoMark;

  final title = ''.obs;

  @override
  bool get useObs => true;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchVideosByThemeId(
      themeId: _themeId,
      page: page,
      pageSize: _pageSize,
      videoMark: _videoMark,
    );
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;

  @override
  Future<IndicatorResult> onRefresh([bool checkNoMore = false]) async {
    final theme = await Api.fetchThemeInfoById(themeId: _themeId);
    if (theme == null) return IndicatorResult.fail;
    title.value = theme.themeName;
    return await super.onRefresh(checkNoMore);
  }

  @override
  void onInit() {
    _themeId = Utils.asType(Get.arguments['id']);
    _videoMark = Utils.asType(Get.arguments['videoMark']);
    super.onInit();
  }
}
