import 'package:json2dart_safe/json2dart.dart';

import '../../utils/enum.dart';

/// tab分类
class HomeClassifyModel {
  final int classifyId;
  final String classifyTitle;
  final HomeClassifyType type;
  final int classifyMark;

  // 目前classifyMark 和videoMark是相同的
  VideoMarkType get videoMark => classifyMark;

  HomeClassifyModel.fromJson(Map<String, dynamic> json)
      : classifyId = json.asInt('classifyId'),
        classifyTitle = json.asString('classifyTitle'),
        type = json.asInt('type', HomeClassifyTypeEnum.none),
        classifyMark = json.asInt('classifyMark');

  static dynamic toBean(dynamic json) => HomeClassifyModel.fromJson(json);
}
