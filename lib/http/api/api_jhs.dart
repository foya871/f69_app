part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiJhs on _Api {
  // 查询聚划算列表
  Future<List<JhsCollectionModel>?> fetchJhsCollectionList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<JhsCollectionModel>(
        url: '/bloggerCollection/queryCollectionList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: JhsCollectionModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // id获取聚划算详情
  Future<JhsCollectionModel?> fetchJhsCollectionById(int collectionId) async {
    try {
      final JhsCollectionModel resp =
          await httpInstance.get<JhsCollectionModel>(
        url: '/bloggerCollection/getByCollectionId',
        queryMap: {'collectionId': collectionId},
        complete: JhsCollectionModel.fromJson,
      );
      return resp; // 这里可能为null,视为错误
    } catch (e) {
      return null;
    }
  }

  // 查询聚划算下的视频
  Future<List<VideoBaseModel>?> fetchJhsVideosByCollectionId({
    required int collectionId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: '/bloggerCollection/getByCollection',
        queryMap: {
          'collectionId': collectionId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 购买聚划算
  Future<BaseRespModel> buyJhsCollection(int collectionId,
      [ApiCodeHandlers? handlers]) {
    return ApiCode.warp(
      httpInstance.post(
        url: '/bloggerCollection/buy',
        body: {'collectionId': collectionId},
      ),
    );
  }
}
