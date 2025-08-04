/*
 * @Author: wdz
 * @Date: 2025-06-21 15:43:29
 * @LastEditTime: 2025-06-21 18:35:46
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/models/game_detail_model/game_detail_model.dart
 */
class GameDetailModel {
  final int? buyNum;
  final String? coverPicture;
  final String? downUrl;
  final List<int>? gameCollectionIds;
  final int? gameId;
  final String? gameIntroduction;
  final double? gameLastVersion;
  final String? gameName;
  final int? hostType;
  final bool? isLock;
  final String? pcDownUrl;
  final int? priceGold;
  final List<String>? publicityList;
  final String? tag;

  GameDetailModel({
    this.buyNum,
    this.coverPicture,
    this.downUrl,
    this.gameCollectionIds,
    this.gameId,
    this.gameIntroduction,
    this.gameLastVersion,
    this.gameName,
    this.hostType,
    this.isLock,
    this.pcDownUrl,
    this.priceGold,
    this.publicityList,
    this.tag,
  });

  factory GameDetailModel.fromJson(Map<String, dynamic> json) {
    return GameDetailModel(
      buyNum: json['buyNum'] as int?,
      coverPicture: json['coverPicture'] as String?,
      downUrl: json['downUrl'] as String?,
      gameCollectionIds:
          (json['gameCollectionIds'] as List<dynamic>?)?.cast<int>(),
      gameId: json['gameId'] as int?,
      gameIntroduction: json['gameIntroduction'] as String?,
      gameLastVersion: (json['gameLastVersion'] as num?)?.toDouble(),
      gameName: json['gameName'] as String?,
      hostType: json['hostType'] as int?,
      isLock: json['isLock'] as bool?,
      pcDownUrl: json['pcDownUrl'] as String?,
      priceGold: json['priceGold'] as int?,
      publicityList: (json['publicityList'] as List<dynamic>?)?.cast<String>(),
      tag: json['tag'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'buyNum': buyNum,
      'coverPicture': coverPicture,
      'downUrl': downUrl,
      'gameCollectionIds': gameCollectionIds,
      'gameId': gameId,
      'gameIntroduction': gameIntroduction,
      'gameLastVersion': gameLastVersion,
      'gameName': gameName,
      'hostType': hostType,
      'isLock': isLock,
      'pcDownUrl': pcDownUrl,
      'priceGold': priceGold,
      'publicityList': publicityList,
      'tag': tag,
    };
  }
}
