import 'dart:async';

import 'package:dio/dio.dart';

import '../../../../http/api/api.dart';
import '../../../../model/play/video_detail_model.dart';
import '../../../../utils/logger.dart';
import '../../../../utils/m3u8_download/m3u8_pre_cache.dart';

class ShortVideoModel {
  final int index;
  final int videoId;
  VideoDetail? detail;
  Completer<VideoDetail?>? _detailCompleter;
  CancelToken? _cancelToken;

  ShortVideoModel(this.videoId, {required this.index});

  bool isFetchingDetail() {
    if (_detailCompleter == null) {
      fetchDetail();
    }
    return _detailCompleter!.isCompleted;
  }

  Future<VideoDetail?> fetchDetail({
    bool forceRetry = false,
    bool preCache = false,
  }) {
    if (_detailCompleter == null) {
      detail = null;
      _cancelToken = CancelToken();
      _detailCompleter = Completer();
      Api.fetchVideoDetailByVideoId(
        videoId: videoId,
        cancelToken: _cancelToken,
      ).then((v) {
        detail = v;
        if (preCache && v != null) {
          M3u8PreCache.add(v.authPlayUrl.toString());
        }
        _detailCompleter!.complete(v);
      });
      logger.d('开始加载动态详情 $videoId');
      return _detailCompleter!.future;
    } else {
      // 强制重试
      if (forceRetry) {
        _cancelToken?.cancel();
        _detailCompleter = null;
        return fetchDetail(preCache: preCache);
      }
    }
    return _detailCompleter!.future;
  }
}
