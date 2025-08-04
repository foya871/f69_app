import 'package:json2dart_safe/json2dart.dart';

import '../utils/enum.dart';
import 'video_base_model.dart';

// 频道
class StationModel {
  final int pageSize; // 换一换pageSize
  final int stationId;
  final String stationName;
  final StationType type;
  final List<VideoBaseModel> videoList;

  StationModel.empty() : this.fromJson({});

  StationModel.fromJson(Map<String, dynamic> json)
      : pageSize = json.asInt('pageSize'),
        stationId = json.asInt('stationId'),
        stationName = json.asString('stationName'),
        type = json.asInt('type', StationTypeEnum.none),
        videoList =
            json.asList<VideoBaseModel>('videoList', VideoBaseModel.toBean) ??
                [];

  static dynamic toBean(dynamic json) => StationModel.fromJson(json);
}

// 单个频道- 暂时只用到名字
class StationInfoModel {
  final int stationId;
  final String stationName;

  StationInfoModel.fromJson(Map<String, dynamic> json)
      : stationId = json.asInt('stationId'),
        stationName = json.asString('stationName');

  static dynamic toBean(dynamic json) => StationInfoModel.fromJson(json);
}
