import 'package:f69_app/models/resource_cell_model/resource_cell_model.dart';
import 'package:f69_app/models/resource_classify_model/resource_classify_model.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/models/resource_detail_model/resource_detail_model.dart';

abstract class ResourceRepository {
  /// 资源分类列表
  Future<List<ResourceClassifyModel>> fetchClassifyList(
      {int? page, int? pageSize});

  /// 资源列表
  Future<List<ResourceCellModel>> fetchResourceList({
    required int page,
    int? classifyId,
    String? title,
  });

  /// 资源详情
  Future<ResourceDetailModel> fetchResourceDetail(int resourceId);

  /// 资源喜欢
  Future<void> fetchResourceLike(int resourceId);

  /// 资源取消喜欢
  Future<void> fetchResourceUnLike(int resourceId);

  /// 资源购买
  Future<void> fetchResourceBuy(int resourceId);

  /// 资源反馈
  Future<void> fetchResourceFeedback(
      int resourceId, String content, int reason);
}

class ResourceRepositoryImpl implements ResourceRepository {
  @override
  Future<List<ResourceClassifyModel>> fetchClassifyList(
      {int? page, int? pageSize}) async {
    List<ResourceClassifyModel> result = await httpInstance.get(
        url: 'resource/resourceClassify',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ResourceClassifyModel.fromJson);
    return result;
  }

  @override
  Future<List<ResourceCellModel>> fetchResourceList({
    required int page,
    int? classifyId,
    String? title,
  }) async {
    Map<String, dynamic> params = {
      'page': page,
      'pageSize': 10,
    };

    if (classifyId != null) {
      params['classifyId'] = classifyId;
    }

    if (title != null) {
      params['title'] = title;
    }

    List<ResourceCellModel> result = await httpInstance.get(
        url: 'resource/list',
        queryMap: params,
        complete: ResourceCellModel.fromJson);
    return result;
  }

  @override
  Future<ResourceDetailModel> fetchResourceDetail(int resourceId) async {
    ResourceDetailModel result = await httpInstance.get(
        url: 'resource/resourceInfo',
        queryMap: {'resourceId': resourceId},
        complete: ResourceDetailModel.fromJson);
    return result;
  }

  @override
  Future<void> fetchResourceLike(int resourceId) async {
    await httpInstance
        .post(url: 'resource/like', body: {'resourceId': resourceId});
  }

  @override
  Future<void> fetchResourceUnLike(int resourceId) async {
    await httpInstance
        .post(url: 'resource/unlike', body: {'resourceId': resourceId});
  }

  @override
  Future<void> fetchResourceBuy(int resourceId) async {
    await httpInstance
        .post(url: 'resource/purResource', body: {'resourceId': resourceId});
  }

  @override
  Future<void> fetchResourceFeedback(
      int resourceId, String content, int reason) async {
    Map<String, dynamic> body = {
      'resourceId': resourceId,
      'content': content,
      'reason': reason,
    };

    await httpInstance.post(url: 'resource/resourceFeed', body: body);
  }
}
