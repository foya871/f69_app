import 'package:f69_app/models/product_cell_model/product_cell_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../repository.dart';

part 'product_search.g.dart';

@riverpod
class ProductSearchVM extends _$ProductSearchVM {
  @override
  List<ProductCellModel> build() => [];

  int _page = 1;
  String _title = '';

  _updateState(List<ProductCellModel> list) {
    if (_page == 1) {
      state = list;
    } else {
      state = [...state, ...list];
    }
  }

  Future<List<ProductCellModel>> _fetch() async {
    final result = await ref
        .read(productsRepositoryProvider)
        .fetchProductList(page: _page, title: _title);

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
