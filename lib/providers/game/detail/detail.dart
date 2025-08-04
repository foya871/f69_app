import 'package:f69_app/models/game_detail_model/game_detail_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../repository.dart';

part 'detail.g.dart';

@riverpod
class GameDetailViewModel extends _$GameDetailViewModel {
  @override
  GameDetailModel build() {
    return GameDetailModel();
  }

  Future<void> init(int id) async {
    final game = await ref.read(gameRepositoryProvider).getGameDetail(id: id);
    state = game;
  }

  Future<void> buyGame(int gameId) async {
    await ref.read(gameRepositoryProvider).buyGame(gameId: gameId);
  }
}
