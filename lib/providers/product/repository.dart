import 'package:f69_app/repositories/product.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

final productsRepositoryProvider = Provider<ProductsRepository>((ref) {
  return ProductsRepositoryImpl();
});
