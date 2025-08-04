import 'package:f69_app/components/product_cell/product_cell.dart';
import 'package:f69_app/providers/product/product_recommend/product_recommend.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class ProductRecommendList extends ConsumerStatefulWidget {
  const ProductRecommendList({super.key, required this.productId});

  final int productId;

  @override
  ConsumerState<ProductRecommendList> createState() =>
      _ProductRecommendListState();
}

class _ProductRecommendListState extends ConsumerState<ProductRecommendList> {
  @override
  void initState() {
    ref.read(productRecommendViewModelProvider.notifier).init(widget.productId);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(productRecommendViewModelProvider);

    return MasonryGridView.builder(
      gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      padding: const EdgeInsets.all(0),
      mainAxisSpacing: 4.w,
      crossAxisSpacing: 4.w,
      // controller: _scrollController,
      // primary: true,
      itemCount: items.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return ProductCellView(product: items[index]);
      },
    );
  }
}
