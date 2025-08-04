import 'package:f69_app/models/resource_cell_model/resource_cell_model.dart';
import 'package:f69_app/providers/resource/repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'list.g.dart';

@riverpod
class ResourceListByClassifyIdVM extends _$ResourceListByClassifyIdVM {
  @override
  List<ResourceCellModel> build() => [];

  int _page = 1;

  late int _classifyId;

  void _updateState(List<ResourceCellModel> list) {
    if (_page == 1) {
      state = list;
    } else {
      state = [...state, ...list];
    }
  }

  Future<List<ResourceCellModel>> _fetch() async {
    final result = await ref.read(resourceRepositoryProvider).fetchResourceList(
          page: _page,
          classifyId: _classifyId,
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

  bool checkIsFinish() {
    return state.length < 10 * _page;
  }

  void init(int classifyId) {
    _classifyId = classifyId;
    _onePage();
    _fetch();
  }
}
