part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiClassify on _Api {
  // 长视频
  Future<List<HomeClassifyModel>?> fetchLongVideoClassifyList() =>
      _fetchClassifyList(1);
  // 短视频
  Future<List<HomeClassifyModel>?> fetchShortVideoClassifyList() =>
      _fetchClassifyList(2);
  // 暗网
  Future<List<HomeClassifyModel>?> fetchDarkWebClassifyList() =>
      _fetchClassifyList(3);

  /// classify的列表
  Future<List<HomeClassifyModel>?> _fetchClassifyList(int classifyMark) async {
    try {
      final resp = await httpInstance.get<HomeClassifyModel>(
        url: 'video/classifyList',
        queryMap: {
          'classifyMark': classifyMark,
        },
        complete: HomeClassifyModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  /// 获取classify下的频道
  Future<List<StationModel>?> fetchStationsByClassifyId({
    required int classifyId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<StationModel>(
        url: 'video/list',
        queryMap: {
          'classifyId': classifyId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: StationModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  /// 获取classify下的视频
  Future<List<VideoBaseModel>?> fetchVideosByClassifyId({
    required int classifyId,
    required int videoMark, //1-长视频 2-短视频 3-暗网
    required int page,
    required int pageSize,
    VideoSortType? sortType,
    int? stationId,
    String? tagTitle,
    String? userId,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/queryVideos',
        queryMap: {
          'classifyId': classifyId,
          'page': page,
          'pageSize': pageSize,
          'sortType': sortType,
          'stationId': stationId,
          'tagTitle': tagTitle,
          'userId': userId,
          'videoMark': videoMark,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  /// 获取classify下专题
  Future<List<ThemeModel>?> fetchThemesByClassifyId({
    required int classifyId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ThemeModel>(
        url: 'theme/list',
        queryMap: {
          'classifyId': classifyId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: ThemeModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
