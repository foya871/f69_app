/*
 * @Author: wangdazhuang
 * @Date: 2024-08-29 15:50:19
 * @LastEditTime: 2024-08-31 15:19:20
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/http/api/api_my_purchase.dart
 */
part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiMyPurchase on _Api {
  // 我的购买
  Future<List<VideoBaseModel>?> fetchMyPurchase({
    required int page,
    required int pageSize,
    int? userId, // ???
    VideoMarkType? videoMark,
  }) async {
    try {
      final resp = await httpInstance.get(
          url: '/video/userPurVideo',
          queryMap: {
            'userId': userId,
            'videoMark': videoMark,
            "page": page,
            "pageSize": pageSize
          },
          complete: VideoBaseModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
