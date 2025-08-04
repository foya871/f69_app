import 'package:json2dart_safe/json2dart.dart';

class PlaySmallAd {
  int? publicityId;
  String? title;
  String? startAt;
  String? endAt;
  int? jumpType;
  String? jumpUrl;
  String? coverPicture;
  int? status;

  PlaySmallAd({
    this.publicityId,
    this.title,
    this.startAt,
    this.endAt,
    this.jumpType,
    this.jumpUrl,
    this.coverPicture,
    this.status,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('publicityId', this.publicityId)
      ..put('title', this.title)
      ..put('startAt', this.startAt)
      ..put('endAt', this.endAt)
      ..put('jumpType', this.jumpType)
      ..put('jumpUrl', this.jumpUrl)
      ..put('coverPicture', this.coverPicture)
      ..put('status', this.status);
  }

  PlaySmallAd.fromJson(Map<String, dynamic> json) {
    this.publicityId = json.asInt('publicityId');
    this.title = json.asString('title');
    this.startAt = json.asString('startAt');
    this.endAt = json.asString('endAt');
    this.jumpType = json.asInt('jumpType');
    this.jumpUrl = json.asString('jumpUrl');
    this.coverPicture = json.asString('coverPicture');
    this.status = json.asInt('status');
  }

  static PlaySmallAd toBean(Map<String, dynamic> json) =>
      PlaySmallAd.fromJson(json);
}
