import 'package:json2dart_safe/json2dart.dart';

class ResourceTopicModel {
  String? id; //话题id
  String? introduction; //话题简介
  String? logo; //话题头像
  String? name; //话题名
  int? participate; //参与人数
  List<String>? participateLogo; //参与人头像
  int? postNum; //话题动态数
  int? subscribeNum; //圈子参加人数
  bool? subscribe;
  bool? selected;

  ResourceTopicModel.empty() : this.fromJson({});

  ResourceTopicModel({
    this.id,
    this.introduction,
    this.logo,
    this.name,
    this.participate,
    this.participateLogo,
    this.postNum,
    this.subscribeNum,
    this.subscribe,
    this.selected,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('introduction', introduction)
      ..put('logo', logo)
      ..put('name', name)
      ..put('participate', participate)
      ..put('participateLogo', participateLogo)
      ..put('subscribe', subscribe)
      ..put('postNum', postNum)
      ..put('subscribeNum', subscribeNum)
      ..put('selected', selected);
  }

  ResourceTopicModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    introduction = json.asString('introduction');
    logo = json.asString('logo');
    name = json.asString('name');
    participate = json.asInt('participate');
    participateLogo = json.asList<String>('participateLogo');
    postNum = json.asInt('postNum');
    subscribeNum = json.asInt('subscribeNum');
    subscribe = json.asBool('subscribe');
    selected = json.asBool('selected');
  }

  static ResourceTopicModel toBean(dynamic json) =>
      ResourceTopicModel.fromJson(json);
}
