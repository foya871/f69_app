part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiBlogger on _Api {
  // 推荐博主
  Future<List<BloggerModel>?> fetchBloggerRecommendList(
    UserUpType upType,
  ) async {
    try {
      final resp = await httpInstance.get<BloggerModel>(
        url: 'blogger/recommendList',
        queryMap: {'upType': upType},
        complete: BloggerModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
