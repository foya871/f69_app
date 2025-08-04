import 'package:f69_app/models/product_cell_model/product_cell_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../repository.dart';

part 'product_list.g.dart';

@riverpod
class ProductListState extends _$ProductListState {
  @override
  List<ProductCellModel> build() => [];

  int page = 1;

  void _updatePage(int page) {
    page = page;
  }

  void addPage() {
    _updatePage(page + 1);
  }

  void onePage() {
    _updatePage(1);
  }

  _updateState(List<ProductCellModel> list) {
    if (page == 1) {
      state = list;
    } else {
      state = [...state, ...list];
    }
  }

  bool checkIsFinish() {
    return state.length < 10 * page;
  }

  Future<List<ProductCellModel>> fetch() async {
    final result =
        await ref.read(productsRepositoryProvider).fetchProductList(page: page);

    _updateState(result);
    return result;
  }
}
