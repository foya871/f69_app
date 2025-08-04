import 'package:json2dart_safe/json2dart.dart';

import 'resource_video_model.dart';

class ResourceReleaseModel {
  int? dynamicType; //动态类型:1-图文 2-视频
  String? title; //动态标题
  String? contentText; //动态文本内容
  double? price; //价格
  List<String>? images; //图片
  List<String>? topics; //话题
  ResourceVideoModel? video; //视频

  ResourceReleaseModel({
    this.dynamicType,
    this.title,
    this.contentText,
    this.price,
    this.images,
    this.topics,
    this.video,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('dynamicType', dynamicType)
      ..put('title', title)
      ..put('contentText', contentText)
      ..put('price', price)
      ..put('images', images)
      ..put('topics', topics)
      ..put('video', video?.toJson());
  }

  ResourceReleaseModel.fromJson(Map<String, dynamic> json) {
    dynamicType = json.asInt('dynamicType');
    title = json.asString('title');
    contentText = json.asString('contentText');
    price = json.asDouble('price');
    images = json.asList<String>('images');
    topics = json.asList<String>('topics');
    video = json.asBean('video',
        (v) => ResourceVideoModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static ResourceReleaseModel toBean(dynamic json) =>
      ResourceReleaseModel.fromJson(json);
}
