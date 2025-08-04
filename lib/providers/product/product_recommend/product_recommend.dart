import 'package:f69_app/models/product_cell_model/product_cell_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../repository.dart';

part 'product_recommend.g.dart';

@riverpod
class ProductRecommendViewModel extends _$ProductRecommendViewModel {
  @override
  List<ProductCellModel> build() => [];

  void init(int productId) async {
    final result = await ref
        .read(productsRepositoryProvider)
        .fetchProductRecommendList(productId: productId);

    state = result;
  }
}
