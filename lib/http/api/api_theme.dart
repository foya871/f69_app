part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiTheme on _Api {
  // 获取专题信息
  Future<ThemeModel?> fetchThemeInfoById({
    required int themeId,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: '/theme/getThemeInfo',
        queryMap: {'themeId': themeId},
        complete: ThemeModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 获取专题下的视频
  Future<List<VideoBaseModel>?> fetchVideosByThemeId({
    required int themeId,
    required int page,
    required int pageSize,
    required VideoMarkType videoMark,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'theme/queryVideos',
        queryMap: {
          'themeId': themeId,
          'page': page,
          'pageSize': pageSize,
          'sortType': null, // 页面上目前还不需要
          'videoMark': videoMark,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
