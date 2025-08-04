import 'package:f69_app/models/product_detail_model/product_detail.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../product_address/product_address.dart';
import '../repository.dart';

part 'product_detail.g.dart';

@riverpod
class ProductDetailViewModel extends _$ProductDetailViewModel {
  @override
  ProductDetailModel build() {
    return ProductDetailModel();
  }

  Future<void> init(int id) async {
    final product =
        await ref.read(productsRepositoryProvider).fetchProductDetail(id);

    state = product;
  }

  Future<void> updateLike() async {
    final isLike = !state.isLike!;
    final productId = state.productId!;
    await ref
        .read(productsRepositoryProvider)
        .fetchProductLike(productId, isLike);
    init(productId);
  }

  Future<void> buy(int goodsNum) async {
    final productId = state.productId!;
    final address = ref.read(productAddressViewModelProvider);

    await ref.read(productsRepositoryProvider).fetchProductBuy(
          productId: productId,
          goodsNum: goodsNum,
          address: address['address'],
          contactDetails: address['contactDetails'],
          detailAddress: address['detailAddress'],
          name: address['name'],
        );
  }
}
