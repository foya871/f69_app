import 'package:f69_app/models/game_cell_model/game_cell_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../repository.dart';

part 'game_list.g.dart';

@riverpod
class GameListViewByCollectionIdVM extends _$GameListViewByCollectionIdVM {
  @override
  List<GameCellModel> build() => [];

  int _page = 1;

  late int _collectionId;

  void _updateState(List<GameCellModel> list) {
    if (_page == 1) {
      state = list;
    } else {
      state = [...state, ...list];
    }
  }

  Future<List<GameCellModel>> _fetch() async {
    final result = await ref
        .read(gameRepositoryProvider)
        .fetchGameList(page: _page, gameCollectionId: _collectionId);

    _updateState(result);
    return result;
  }

  void _addPage() {
    _page = _page + 1;
  }

  void _onePage() {
    _page = 1;
  }

  Future<void> refresh() async {
    _onePage();
    await _fetch();
  }

  Future<void> loadMore() async {
    _addPage();
    await _fetch();
  }

  bool checkIsFinish() {
    return state.length < 10 * _page;
  }

  void init(int gameCollectionId) {
    _collectionId = gameCollectionId;
    _onePage();
    _fetch();
  }
}
