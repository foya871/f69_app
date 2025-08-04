import 'package:f69_app/models/game_collection_model/game_collection_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../repository.dart';

part 'collection.g.dart';

@riverpod
class GameCollectionIdVM extends _$GameCollectionIdVM {
  @override
  int build() => 0;

  void init(int id) {
    state = id;
  }
}

@riverpod
class GameCollectionListVM extends _$GameCollectionListVM {
  @override
  List<GameCollectionModel> build() => [];

  Future<List<GameCollectionModel>> init() async {
    final res = await ref.read(gameRepositoryProvider).getGameCollection();

    if (res.isNotEmpty) {
      ref
          .read(gameCollectionIdVMProvider.notifier)
          .init(res[0].gameCollectionId ?? 0);
    }

    state = res;
    return res;
  }
}
