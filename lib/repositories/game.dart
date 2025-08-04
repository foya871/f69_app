import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/models/game_cell_model/game_cell_model.dart';
import 'package:f69_app/models/game_collection_model/game_collection_model.dart';
import 'package:f69_app/models/game_detail_model/game_detail_model.dart';

abstract class GamesRepository {
  Future<List<GameCollectionModel>> getGameCollection();

  Future<List<GameCellModel>> fetchGameList({
    required int page,
    int? gameCollectionId,
    String? title,
  });

  Future<List<GameCellModel>> getGameBuyRecord({
    required int page,
    required int pageSize,
  });

  Future<GameDetailModel> getGameDetail({
    required int id,
  });

  Future<void> buyGame({
    required int gameId,
  });
}

class GamesRepositoryImpl implements GamesRepository {
  @override
  Future<List<GameCollectionModel>> getGameCollection() async {
    List<GameCollectionModel> result = await httpInstance.get(
      url: 'adultgame/getGameCollection',
      queryMap: {
        'page': 1,
        'pageSize': 30,
      },
      complete: GameCollectionModel.fromJson,
    );

    return result;
  }

  @override
  Future<List<GameCellModel>> fetchGameList({
    required int page,
    int? gameCollectionId,
    String? title,
  }) async {
    Map<String, dynamic> params = {
      'page': page,
      'pageSize': 10,
    };

    if (gameCollectionId != null) {
      params['gameCollectionId'] = gameCollectionId;
    }

    if (title != null) {
      params['title'] = title;
    }

    List<GameCellModel> result = await httpInstance.get(
      url: 'adultgame/getGameList',
      queryMap: params,
      complete: GameCellModel.fromJson,
    );
    return result;
  }

  @override
  Future<List<GameCellModel>> getGameBuyRecord({
    required int page,
    required int pageSize,
  }) async {
    List<GameCellModel> result = await httpInstance.get(
      url: 'adultgame/getBuyGameRecord',
      queryMap: {
        'page': page,
        'pageSize': pageSize,
      },
      complete: GameCellModel.fromJson,
    );
    return result;
  }

  @override
  Future<GameDetailModel> getGameDetail({
    required int id,
  }) async {
    GameDetailModel result = await httpInstance.get(
      url: 'adultgame/gameDetail',
      queryMap: {
        'id': id,
      },
      complete: GameDetailModel.fromJson,
    );
    return result;
  }

  @override
  Future<void> buyGame({
    required int gameId,
  }) async {
    await httpInstance.post(
      url: 'adultgame/buyGame',
      body: {
        'gameId': gameId,
      },
    );
  }
}
