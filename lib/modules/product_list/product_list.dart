/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-27 20:24:08
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2025-01-06 16:38:52
 * @FilePath: /f69_app/lib/src/modules/product_list/product_list.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:easy_refresh/easy_refresh.dart';

import 'package:f69_app/components/ad_banner/universal_banner.dart';

import 'package:f69_app/components/product_cell/product_cell.dart';
import 'package:f69_app/models/product_cell_model/product_cell_model.dart';
// import 'package:f69_app/src/components/pull_refresh_grid/pull_refresh_grid.dart';
// import 'package:f69_app/src/models/product_cell_model/product_cell_model.dart';
import 'package:f69_app/providers/product/product_list/product_list.dart';
import 'package:f69_app/utils/ad_utils.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class ProductListView extends ConsumerStatefulWidget {
  const ProductListView({super.key});

  @override
  ConsumerState<ProductListView> createState() => _ProductListViewState();
}

class _ProductListViewState extends ConsumerState<ProductListView> {
  final refreshController = EasyRefreshController();

  @override
  void initState() {
    ref.read(productListStateProvider.notifier).fetch();
    super.initState();
  }

  @override
  void dispose() {
    refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(productListStateProvider);
    const place = AdPlaceNameEnum.INDEX_RECOMMEND;
    final interval = AdUtils.interval(place);
    return EasyRefresh(
      onRefresh: () async {
        ref.read(productListStateProvider.notifier).onePage();
        await ref.read(productListStateProvider.notifier).fetch();

        final isFinish =
            ref.read(productListStateProvider.notifier).checkIsFinish();

        refreshController.finishRefresh(
            isFinish ? IndicatorResult.noMore : IndicatorResult.success, true);
      },
      onLoad: () async {
        ref.read(productListStateProvider.notifier).addPage();
        await ref.read(productListStateProvider.notifier).fetch();

        final isFinish =
            ref.read(productListStateProvider.notifier).checkIsFinish();

        refreshController.finishLoad(
            isFinish ? IndicatorResult.noMore : IndicatorResult.success, true);
      },
      controller: refreshController,
      child: MasonryGridView.builder(
        gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        padding: const EdgeInsets.all(0),
        mainAxisSpacing: 4.w,
        crossAxisSpacing: 4.w,
        // controller: _scrollController,
        // primary: true,
        itemCount: AdUtils.withAdLength(items.length, interval: interval),
        shrinkWrap: true,
        // physics: const NeverScrollableScrollPhysics(),

        itemBuilder: (BuildContext context, int index) {
          final model = AdUtils.modelByBuildIndex(index,
              models: items, interval: interval, place: place);
          if (model is ProductCellModel) {
            return ProductCellView(product: model);
          }
          return const UniversalBanner(
            adress: place,
            height: 189,
          );
        },
      ),
    );
  }
}
