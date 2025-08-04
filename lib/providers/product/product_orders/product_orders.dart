/*
 * @Author: wdz
 * @Date: 2025-06-21 15:43:29
 * @LastEditTime: 2025-06-21 18:43:24
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/providers/product/product_orders/product_orders.dart
 */
// fetchPorductOrders
import 'package:f69_app/models/product_order_cell_model/product_order_cell_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../repository.dart';

part 'product_orders.g.dart';

@riverpod
class ProductOrdersViewModel extends _$ProductOrdersViewModel {
  @override
  List<ProductOrderCellModel> build() => [];

  final Map<String, dynamic> _params = {
    'page': 1,
    'pageSize': 10,
  };

  void addPage() {
    _params['page'] = _params['page'] + 1;
    _fetch();
  }

  void onePage() {
    _params['page'] = 1;
    _fetch();
  }

  Future<void> _fetch() async {
    final result = await ref
        .read(productsRepositoryProvider)
        .fetchPorductOrders(params: _params);

    int page = _params['page'];

    if (page == 1) {
      state = result;
    } else {
      state = [...state, ...result];
    }
  }

  void init() async {
    await _fetch();
  }

  Future<void> arrived(String tradeNo) async {
    try {
      await ref.read(productsRepositoryProvider).fetchArrived(params: {
        'tradeNo': tradeNo,
      });
    } catch (e) {}
  }

  void updateOrderArrived(String tradeNo) {
    state = state.map((order) {
      if (order.tradeNo == tradeNo) {
        final json = order.toJson();
        json['isArrived'] = true;
        final model = ProductOrderCellModel.fromJson(json);
        return model;
      }
      return order;
    }).toList();
  }
}
