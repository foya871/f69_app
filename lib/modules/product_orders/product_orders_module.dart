import 'package:f69_app/providers/product/product_orders/product_orders.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:f69_app/components/product_order_cell/product_order_cell.dart';

class ProductOrdersView extends ConsumerStatefulWidget {
  const ProductOrdersView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ProductOrdersViewState();
}

class _ProductOrdersViewState extends ConsumerState<ProductOrdersView> {
  @override
  void initState() {
    super.initState();
    ref.read(productOrdersViewModelProvider.notifier).init();
  }

  @override
  Widget build(BuildContext context) {
    final productOrders = ref.watch(productOrdersViewModelProvider);

    return Column(
      children: [
        for (var order in productOrders) ProductOrderCellView(orderInfo: order),
      ],
    );
  }
}
