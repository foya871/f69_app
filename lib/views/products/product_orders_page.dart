import 'package:f69_app/modules/product_orders/product_orders_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductOrdersViewPage extends ConsumerStatefulWidget {
  const ProductOrdersViewPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ProductOrdersViewState();
}

class _ProductOrdersViewState extends ConsumerState<ProductOrdersViewPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('我的订单'),
        ),
        body: const SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(14.0),
            child: ProductOrdersView(),
          ),
        ),
      ),
    );
  }
}
