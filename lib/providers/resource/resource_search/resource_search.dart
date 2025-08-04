import 'package:f69_app/models/resource_cell_model/resource_cell_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../repository.dart';

part 'resource_search.g.dart';

@riverpod
class ResourceSearchVM extends _$ResourceSearchVM {
  @override
  List<ResourceCellModel> build() => [];

  int _page = 1;

  String _title = '';

  _updateState(List<ResourceCellModel> list) {
    if (_page == 1) {
      state = list;
    } else {
      state = [...state, ...list];
    }
  }

  Future<List<ResourceCellModel>> _fetch() async {
    final result = await ref.read(resourceRepositoryProvider).fetchResourceList(
          page: _page,
          title: _title,
        );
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

  bool checkNoMore() {
    return state.length < 10 * _page;
  }

  void init(String keyword) {
    _title = keyword;
    _onePage();
    _fetch();
  }
}
