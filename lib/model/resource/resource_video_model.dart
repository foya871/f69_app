import 'package:json2dart_safe/json2dart.dart';

class ResourceVideoModel {
  String? videoUrl;
  String? authKey;
  String? coverImg;
  int? height;
  int? width;
  String? id;
  int? playTime;
  String? resourceTitle;
  String? title;
  CdnRsp? cdnRes;

  ResourceVideoModel({
    this.videoUrl,
    this.authKey,
    this.coverImg,
    this.height,
    this.width,
    this.id,
    this.playTime,
    this.resourceTitle,
    this.title,
    this.cdnRes,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('videoUrl', videoUrl)
      ..put('authKey', authKey)
      ..put('coverImg', coverImg)
      ..put('height', height)
      ..put('width', width)
      ..put('id', id)
      ..put('playTime', playTime)
      ..put('resourceTitle', resourceTitle)
      ..put('title', title)
      ..put('cdnRes', cdnRes);
  }

  ResourceVideoModel.fromJson(Map<String, dynamic> json) {
    videoUrl = json.asString('videoUrl');
    authKey = json.asString('authKey');
    coverImg = json.asString('coverImg');
    height = json.asInt('height');
    width = json.asInt('width');
    id = json.asString('id');
    playTime = json.asInt('playTime');
    resourceTitle = json.asString('resourceTitle');
    title = json.asString('title');
    cdnRes = json.asBean(
        'cdnRes', (v) => CdnRsp.fromJson(Map<String, dynamic>.from(v)));
  }

  static ResourceVideoModel toBean(dynamic json) =>
      ResourceVideoModel.fromJson(json);
}

class CdnRsp {
  String? id;
  String? line;
  String? mark;
  bool? vip;

  CdnRsp({
    this.id,
    this.line,
    this.mark,
    this.vip,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('id', this.id)
      ..put('line', this.line)
      ..put('mark', this.mark)
      ..put('vip', this.vip);
  }

  CdnRsp.fromJson(Map<String, dynamic> json) {
    this.id = json.asString('id');
    this.line = json.asString('line');
    this.mark = json.asString('mark');
    this.vip = json.asBool('vip');
  }

  static CdnRsp toBean(Map<String, dynamic> json) => CdnRsp.fromJson(json);
}
