/*
 * @Author: wdz
 * @Date: 2025-06-21 15:43:29
 * @LastEditTime: 2025-06-21 18:34:40
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/models/game_collection_model/game_collection_model.dart
 */
class GameCollectionModel {
  final int? gameCollectionId;
  final String? gameCollectionName;

  GameCollectionModel({
    this.gameCollectionId,
    this.gameCollectionName,
  });

  factory GameCollectionModel.fromJson(Map<String, dynamic> json) {
    return GameCollectionModel(
      gameCollectionId: json['gameCollectionId'] as int?,
      gameCollectionName: json['gameCollectionName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gameCollectionId': gameCollectionId,
      'gameCollectionName': gameCollectionName,
    };
  }
}
