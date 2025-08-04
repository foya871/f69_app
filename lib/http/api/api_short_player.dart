part of 'api.dart';

// ignore: library_private_types_in_public_api

extension ApiShortPlayer on _Api {
  ///线路CDN列表
  Future<List<CdnRsp>> fetchCdnLines() async {
    try {
      final resp = await httpInstance.get<CdnRsp>(
        url: 'video/cdn/cdnList',
        complete: CdnRsp.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///详情
  Future<VideoDetail?> fetchVideoDetailByVideoId({
    required int videoId,
    CancelToken? cancelToken,
  }) async {
    try {
      final resp = await httpInstance.get<VideoDetail>(
        url: "video/getVideoById",
        complete: VideoDetail.fromJson,
        queryMap: {"videoId": videoId},
        token: cancelToken,
      );
      return resp;
    } catch (_) {
      return null;
    }
  }
}
