import 'package:f69_app/model/community/community_video_model.dart';
import 'package:json2dart_safe/json2dart.dart';

class CommunityContentModel {
  List<String>? images; //图片
  String? text; //文本内容
  String? image; //图片
  int? type; //动态类型:0-普通 1-图片 2-视频 3-关联帖子
  CommunityVideoModel? video;

  CommunityContentModel.addText(int this.type, String this.text);

  CommunityContentModel.addImage(int this.type, String this.image);

  CommunityContentModel.addImages(int this.type, List<String> this.images);

  CommunityContentModel.addVideo(int this.type, CommunityVideoModel this.video);

  CommunityContentModel({
    this.images,
    this.text,
    this.type,
    this.video,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('images', images)
      ..put('text', text)
      ..put('type', type)
      ..put('video', video);
  }

  CommunityContentModel.fromJson(Map<String, dynamic> json) {
    images = json.asList<String>('images');
    text = json.asString('text');
    type = json.asInt('type');
    video = json.asBean('video',
        (v) => CommunityVideoModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static CommunityContentModel toBean(dynamic json) =>
      CommunityContentModel.fromJson(json);
}
