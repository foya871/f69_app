import 'package:f69_app/model/resource/resource_video_model.dart';
import 'package:json2dart_safe/json2dart.dart';

import '../../env/environment_service.dart';
import '../../utils/enum.dart';
import '../../utils/extension.dart';

class VideoDetail {
  bool? attention;
  String? authKey;
  int? bu;
  bool? canWatch;
  CdnRsp? cdnRes;
  String? checkSum;
  int? collectionId;
  String? collectionName;
  int? commentNum;
  List<String>? coverImg;
  String? createdAt;
  int? fakeFavorites;
  int? fakeLikes;
  int? fakeShareNum;
  int? fakeWatchNum;
  bool? favorite;
  int? height;
  bool? like;
  String? logo;
  String? nickName;
  int? playTime;
  double? price;
//不能关于原因 1-无次数 2-需要付费 3-需要vip 4-无粉丝团门票
  VideoReasonTypeEnum? reasonType;
  int? size;
  String? title;
  int? userId;
  List<String>? verticalImg;
  int? videoId;
//视频类型：0-普通视频 1-VIP视频 2-付费视频
  VideoTypeEnum? videoType;
  String? videoUrl;
  int? width;
  int? workNum;
  List<String>? tagTitles;

  Uri get authPlayUrl =>
      Environment.buildAuthPlayUrl(videoUrl: videoUrl, authKey: authKey);
  String get priceText => price?.toStringAsShort() ?? '';
  String get cover => coverImg?.firstOrNull ?? '';
  String get vFirstCover {
    final v = verticalImg?.firstOrNull;
    if (v != null && v.isNotEmpty) return v;
    return cover;
  }

  void onToggleLikeSuccess() {
    final old = like ?? false;
    if (old) {
      fakeLikes = fakeLikes! - 1;
      if (fakeLikes! < 0) {
        fakeLikes = 0;
      }
    } else {
      fakeLikes = fakeLikes! + 1;
    }
    like = !old;
  }

  void onToggleFavSuccess() {
    final old = favorite ?? false;
    if (old) {
      fakeFavorites = fakeFavorites! - 1;
      if (fakeFavorites! < 0) {
        fakeFavorites = 0;
      }
    } else {
      fakeFavorites = fakeFavorites! + 1;
    }
    favorite = !old;
  }

  void onToggleAttentionSuccess() {
    final old = attention ?? false;
    attention = !old;
  }

  VideoDetail(
      {this.attention,
      this.authKey,
      this.bu,
      this.canWatch,
      this.checkSum,
      this.collectionId,
      this.collectionName,
      this.commentNum,
      this.coverImg,
      this.createdAt,
      this.fakeFavorites,
      this.fakeLikes,
      this.fakeShareNum,
      this.fakeWatchNum,
      this.favorite,
      this.height,
      this.like,
      this.logo,
      this.nickName,
      this.playTime,
      this.price,
      this.reasonType,
      this.size,
      this.title,
      this.userId,
      this.verticalImg,
      this.videoId,
      this.videoType,
      this.videoUrl,
      this.width,
      this.workNum,
      this.tagTitles});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('attention', this.attention)
      ..put('authKey', this.authKey)
      ..put('bu', this.bu)
      ..put('canWatch', this.canWatch)
      ..put('cdnRes', this.cdnRes)
      ..put('checkSum', this.checkSum)
      ..put('collectionId', this.collectionId)
      ..put('collectionName', this.collectionName)
      ..put('commentNum', this.commentNum)
      ..put('coverImg', this.coverImg)
      ..put('createdAt', this.createdAt)
      ..put('fakeFavorites', this.fakeFavorites)
      ..put('fakeLikes', this.fakeLikes)
      ..put('fakeShareNum', this.fakeShareNum)
      ..put('fakeWatchNum', this.fakeWatchNum)
      ..put('favorite', this.favorite)
      ..put('height', this.height)
      ..put('like', this.like)
      ..put('logo', this.logo)
      ..put('nickName', this.nickName)
      ..put('playTime', this.playTime)
      ..put('price', this.price)
      ..put('reasonType', this.reasonType)
      ..put('size', this.size)
      ..put('title', this.title)
      ..put('userId', this.userId)
      ..put('verticalImg', this.verticalImg)
      ..put('videoId', this.videoId)
      ..put('videoType', this.videoType)
      ..put('videoUrl', this.videoUrl)
      ..put('width', this.width)
      ..put('workNum', this.workNum)
      ..put('tagTitles', this.tagTitles);
  }

  VideoDetail.fromJson(Map<String, dynamic> json) {
    this.tagTitles = json.asList<String>('tagTitles', null);
    this.attention = json.asBool('attention');
    this.authKey = json.asString('authKey');
    this.bu = json.asInt('bu');
    this.canWatch = json.asBool('canWatch');
    this.cdnRes = json.asBean(
        "cdnRes", (v) => CdnRsp.fromJson(Map<String, dynamic>.from(v)));
    this.checkSum = json.asString('checkSum');
    this.collectionId = json.asInt('collectionId');
    this.collectionName = json.asString('collectionName');
    this.commentNum = json.asInt('commentNum');
    this.coverImg = json.asList<String>('coverImg', null);
    this.createdAt = json.asString('createdAt');
    this.fakeFavorites = json.asInt('fakeFavorites');
    this.fakeLikes = json.asInt('fakeLikes');
    this.fakeShareNum = json.asInt('fakeShareNum');
    this.fakeWatchNum = json.asInt('fakeWatchNum');
    this.favorite = json.asBool('favorite');
    this.height = json.asInt('height');
    this.like = json.asBool('like');
    this.logo = json.asString('logo');
    this.nickName = json.asString('nickName');
    this.playTime = json.asInt('playTime');
    this.price = json.asDouble('price');
    this.reasonType = json.asInt('reasonType');
    this.size = json.asInt('size');
    this.title = json.asString('title');
    this.userId = json.asInt('userId');
    this.verticalImg = json.asList<String>('verticalImg', null);
    this.videoId = json.asInt('videoId');
    this.videoType = json.asInt('videoType');
    this.videoUrl = json.asString('videoUrl');
    this.width = json.asInt('width');
    this.workNum = json.asInt('workNum');
  }

  static dynamic toBean(Map json) =>
      VideoDetail.fromJson(Map<String, dynamic>.from(json));
}
