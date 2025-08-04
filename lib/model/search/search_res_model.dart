import 'package:f69_app/model/blogger/blogger_models.dart';
import 'package:f69_app/model/video_base_model.dart';
import 'package:json2dart_safe/json2dart.dart';

class SearchResModel {
  List<BloggerModel>? bloggerList;
  int? creatorNum;
  String? domain;
  int? producerNum;
  List<VideoBaseModel>? videoList;
  int? videoNum;
  int? videoTagNum;

  SearchResModel({
    this.bloggerList,
    this.creatorNum,
    this.domain,
    this.producerNum,
    this.videoList,
    this.videoNum,
    this.videoTagNum,
  });

  SearchResModel.fromJson(Map<String, dynamic> json) {
    this.bloggerList = json.asList<BloggerModel>('bloggerList',
        (v) => BloggerModel.fromJson(Map<String, dynamic>.from(v)));
    this.creatorNum = json.asInt('creatorNum');
    this.domain = json.asString('domain');
    this.producerNum = json.asInt('producerNum');
    this.videoList = json.asList<VideoBaseModel>('videoList',
        (v) => VideoBaseModel.fromJson(Map<String, dynamic>.from(v)));
    this.videoNum = json.asInt('videoNum');
    this.videoTagNum = json.asInt('videoTagNum');
  }

  static SearchResModel toBean(Map<String, dynamic> json) =>
      SearchResModel.fromJson(json);
}

class BloggerList {
  String? area;
  int? bu;
  String? bust;
  int? gender;
  bool? isAttention;
  String? logo;
  String? nickName;
  int? playNum;
  int? upType;
  int? userId;
  int? workNum;

  BloggerList({
    this.area,
    this.bu,
    this.bust,
    this.gender,
    this.isAttention,
    this.logo,
    this.nickName,
    this.playNum,
    this.upType,
    this.userId,
    this.workNum,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('area', this.area)
      ..put('bu', this.bu)
      ..put('bust', this.bust)
      ..put('gender', this.gender)
      ..put('isAttention', this.isAttention)
      ..put('logo', this.logo)
      ..put('nickName', this.nickName)
      ..put('playNum', this.playNum)
      ..put('upType', this.upType)
      ..put('userId', this.userId)
      ..put('workNum', this.workNum);
  }

  BloggerList.fromJson(Map<String, dynamic> json) {
    this.area = json.asString('area');
    this.bu = json.asInt('bu');
    this.bust = json.asString('bust');
    this.gender = json.asInt('gender');
    this.isAttention = json.asBool('isAttention');
    this.logo = json.asString('logo');
    this.nickName = json.asString('nickName');
    this.playNum = json.asInt('playNum');
    this.upType = json.asInt('upType');
    this.userId = json.asInt('userId');
    this.workNum = json.asInt('workNum');
  }
}

class VideoList {
  bool? attention;
  int? buyType;
  int? classifyId;
  String? collectionName;
  int? commentNum;
  List<String>? coverImg;
  String? createdAt;
  int? disPrice;
  int? fakeFavorites;
  int? fakeLikes;
  int? fakeShareNum;
  int? fakeWatchNum;
  bool? favorite;
  int? featuredOrFans;
  int? incomeCount;
  bool? like;
  String? logo;
  String? nickName;
  int? playTime;
  String? previewUrl;
  int? price;
  int? size;
  List<int>? stationIds;
  List<String>? stationNames;
  String? subtitle;
  List<String>? tagTitles;
  String? title;
  String? updatedAt;
  int? userId;
  List<String>? verticalImg;
  int? videoId;
  int? videoMark;
  int? videoType;
  String? videoUrl;

  VideoList({
    this.attention,
    this.buyType,
    this.classifyId,
    this.collectionName,
    this.commentNum,
    this.coverImg,
    this.createdAt,
    this.disPrice,
    this.fakeFavorites,
    this.fakeLikes,
    this.fakeShareNum,
    this.fakeWatchNum,
    this.favorite,
    this.featuredOrFans,
    this.incomeCount,
    this.like,
    this.logo,
    this.nickName,
    this.playTime,
    this.previewUrl,
    this.price,
    this.size,
    this.stationIds,
    this.stationNames,
    this.subtitle,
    this.tagTitles,
    this.title,
    this.updatedAt,
    this.userId,
    this.verticalImg,
    this.videoId,
    this.videoMark,
    this.videoType,
    this.videoUrl,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('attention', this.attention)
      ..put('buyType', this.buyType)
      ..put('classifyId', this.classifyId)
      ..put('collectionName', this.collectionName)
      ..put('commentNum', this.commentNum)
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('disPrice', this.disPrice)
      ..put('fakeFavorites', this.fakeFavorites)
      ..put('fakeLikes', this.fakeLikes)
      ..put('fakeShareNum', this.fakeShareNum)
      ..put('fakeWatchNum', this.fakeWatchNum)
      ..put('favorite', this.favorite)
      ..put('featuredOrFans', this.featuredOrFans)
      ..put('incomeCount', this.incomeCount)
      ..put('like', this.like)
      ..put('logo', this.logo)
      ..put('nickName', this.nickName)
      ..put('playTime', this.playTime)
      ..put('previewUrl', this.previewUrl)
      ..put('price', this.price)
      ..put('size', this.size)
      ..put('stationIds', this.stationIds)
      ..put('stationNames', this.stationNames)
      ..put('subtitle', this.subtitle)
      ..put('tagTitles', this.tagTitles)
      ..put('title', this.title)
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId)
      ..put('verticalImg', this.verticalImg)
      ..put('videoId', this.videoId)
      ..put('videoMark', this.videoMark)
      ..put('videoType', this.videoType)
      ..put('videoUrl', this.videoUrl);
  }

  VideoList.fromJson(Map<String, dynamic> json) {
    this.attention = json.asBool('attention');
    this.buyType = json.asInt('buyType');
    this.classifyId = json.asInt('classifyId');
    this.collectionName = json.asString('collectionName');
    this.commentNum = json.asInt('commentNum');
    this.coverImg = json.asList<String>('coverImg', null);
    this.createdAt = json.asString('createdAt');
    this.disPrice = json.asInt('disPrice');
    this.fakeFavorites = json.asInt('fakeFavorites');
    this.fakeLikes = json.asInt('fakeLikes');
    this.fakeShareNum = json.asInt('fakeShareNum');
    this.fakeWatchNum = json.asInt('fakeWatchNum');
    this.favorite = json.asBool('favorite');
    this.featuredOrFans = json.asInt('featuredOrFans');
    this.incomeCount = json.asInt('incomeCount');
    this.like = json.asBool('like');
    this.logo = json.asString('logo');
    this.nickName = json.asString('nickName');
    this.playTime = json.asInt('playTime');
    this.previewUrl = json.asString('previewUrl');
    this.price = json.asInt('price');
    this.size = json.asInt('size');
    this.stationIds = json.asList<int>('stationIds', null);
    this.stationNames = json.asList<String>('stationNames', null);
    this.subtitle = json.asString('subtitle');
    this.tagTitles = json.asList<String>('tagTitles', null);
    this.title = json.asString('title');
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
    this.verticalImg = json.asList<String>('verticalImg', null);
    this.videoId = json.asInt('videoId');
    this.videoMark = json.asInt('videoMark');
    this.videoType = json.asInt('videoType');
    this.videoUrl = json.asString('videoUrl');
  }
}
