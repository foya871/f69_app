part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiVideo on _Api {
  // 收藏视频
  Future<bool> favoriteVideo(int id) async {
    try {
      final _ = await httpInstance.post(
        url: '/video/favoriteVideo',
        body: {'videoId': id},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // 取消收藏
  Future<bool> cancelVideoFavorite(int id) async {
    try {
      final _ = await httpInstance.post(
        url: '/video/cancelVideoFavorite',
        body: {'videoId': id},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // toogle 收藏
  Future<bool> toggleVideoFavorite(int id, {required bool? favorite}) =>
      favorite == true ? cancelVideoFavorite(id) : favoriteVideo(id);

  // 点赞视频
  Future<bool> likeVideo(int id) async {
    try {
      final _ = await httpInstance.post(
        url: '/video/likeVideo',
        body: {'videoId': id},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // 取消点赞视频
  Future<bool> cancelVideoLike(int id) async {
    try {
      final _ = await httpInstance.post(
        url: '/video/cancelVideoLike',
        body: {'videoId': id},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // toogle 点赞
  Future<bool> toggleVideoLike(int id, {required bool? like}) =>
      like == true ? cancelVideoLike(id) : likeVideo(id);

  Future<List<CommentModel>?> getVideoComment({
    required int videoId,
    required int page,
    required int pageSize,
    int? parentId,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/commentList',
        queryMap: {
          'videoId': videoId,
          'parentId': parentId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommentModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<bool> saveVideoComment({
    required String content,
    required int videoId,
    int? parentId,
    int? childId,
  }) async {
    try {
      await httpInstance.post(
        url: 'video/saveComment',
        body: {
          'videoId': videoId,
          'content': content,
          'topId': parentId,
          'parentId': childId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<int>?> getShortRecommendList(
      {required int page, required int pageSize}) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/recommendList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
      );
      if (resp is Map && resp['data'] is List) {
        return List<int>.from(resp['data']);
      }
      return [];
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoBaseModel>?> getShortVideoByTags({
    required List<String> tagsTitles,
    required int page,
    required int pageSize,
    int? sortType,
  }) =>
      _getVideoByTags(
        tagsTitles: tagsTitles,
        page: page,
        pageSize: pageSize,
        sortType: sortType,
        videoMark: 2,
      );

  Future<List<VideoBaseModel>?> _getVideoByTags({
    required List<String> tagsTitles,
    required int page,
    required int pageSize,
    required int videoMark, // 1-长视频 2-短视频
    int? sortType,
  }) async {
    try {
      final resp = await httpInstance.post<VideoBaseModel>(
        url: 'video/getVideosByTags',
        body: {
          'tagsTitles': tagsTitles,
          'page': page,
          'pageSize': pageSize,
          'videoMark': videoMark,
          'sortType': sortType,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<BloggerModel?> fetchBloggerByUserId({required int userId}) async {
    try {
      final result = await httpInstance.get<BloggerModel>(
        url: "blogger/getByUserId",
        complete: BloggerModel.fromJson,
        queryMap: {"userId": userId},
      );
      return result;
    } catch (_) {
      return null;
    }
  }

  Future<List<VideoBaseModel>> fetchGuessLikeList(
      {required int videoId}) async {
    try {
      List<VideoBaseModel>? resp = await httpInstance.get<VideoBaseModel>(
          url: "video/guessLike",
          complete: VideoBaseModel.fromJson,
          queryMap: {"videoId": videoId});
      if (resp == null) return [];
      return resp;
    } catch (_) {
      return [];
    }
  }

  Future<VideoDetail?> fetchViodeoByVideoId({required int videoId}) async {
    try {
      final result = await httpInstance.get<VideoDetail>(
        url: "video/getVideoById",
        complete: VideoDetail.fromJson,
        queryMap: {"videoId": videoId},
      );
      if (result == null) return null;
      return result;
    } catch (_) {
      return null;
    }
  }
}
