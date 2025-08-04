import 'package:json2dart_safe/json2dart.dart';

import '../utils/enum.dart';
import '../utils/extension.dart';

class VideoBaseModel {
  bool? attention;
  int? buyType;
  int? classifyId;
  String? collectionName;
  int? commentNum;
  List<String>? coverImg;
  String? createdAt;
  double? disPrice;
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
  double? price;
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
  VideoTypeEnum? videoType;
  String? videoUrl;
  int? buyNum;
  bool? isSelected;

  String get cover => coverImg?.firstOrNull ?? '';
  String get priceText => price?.toStringAsShort() ?? '';

  VideoBaseModel(
      {this.attention,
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
      this.buyNum,
      this.isSelected});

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
      ..put('videoUrl', this.videoUrl)
      ..put('buyNum', this.buyNum)
      ..put('isSelected', this.isSelected);
  }

  VideoBaseModel.fromJson(Map<String, dynamic> json) {
    this.attention = json.asBool('attention');
    this.buyType = json.asInt('buyType');
    this.classifyId = json.asInt('classifyId');
    this.collectionName = json.asString('collectionName');
    this.commentNum = json.asInt('commentNum');
    this.coverImg = json.asList<String>('coverImg', null);
    this.createdAt = json.asString('createdAt');
    this.disPrice = json.asDouble('disPrice');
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
    this.price = json.asDouble('price');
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
    this.buyNum = json.asInt('buyNum');
    this.isSelected = json.asBool('isSelected');
  }

  static dynamic toBean(dynamic json) => VideoBaseModel.fromJson(json);
}
