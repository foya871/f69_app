/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-27 20:24:08
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2025-01-06 16:40:04
 * @FilePath: /f69_app/lib/src/modules/resource_list_by_classify/resource_list_by_classify.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:easy_refresh/easy_refresh.dart';
import 'package:f69_app/components/ad_banner/universal_banner.dart';

import 'package:f69_app/components/ad_banner/waterfull_ad.dart';
import 'package:f69_app/components/resource_cell/resource_cell.dart';
import 'package:f69_app/models/resource_cell_model/resource_cell_model.dart';
import 'package:f69_app/providers/resource/classify_list/classify_list.dart';
import 'package:f69_app/providers/resource/list/list.dart';
import 'package:f69_app/utils/ad_utils.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class ResourceListByClassifyView extends ConsumerStatefulWidget {
  const ResourceListByClassifyView({super.key});

  @override
  ConsumerState<ResourceListByClassifyView> createState() =>
      _ResourceListByClassifyViewState();
}

class _ResourceListByClassifyViewState
    extends ConsumerState<ResourceListByClassifyView> {
  final refreshController = EasyRefreshController();

  @override
  void initState() {
    final classifyIdVM = ref.read(resourceClassifyIdVMProvider);

    if (classifyIdVM != 0) {
      ref.read(resourceListByClassifyIdVMProvider.notifier).init(classifyIdVM);
    }
    super.initState();
  }

  @override
  void dispose() {
    refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(resourceListByClassifyIdVMProvider);
    const place = AdPlaceNameEnum.INDEX_RECOMMEND;
    final interval = AdUtils.interval(place);
    return EasyRefresh(
      onRefresh: () async {
        await ref.read(resourceListByClassifyIdVMProvider.notifier).refresh();

        final isFinish = ref
            .read(resourceListByClassifyIdVMProvider.notifier)
            .checkIsFinish();

        refreshController.finishLoad(
            isFinish ? IndicatorResult.noMore : IndicatorResult.success, true);
      },
      onLoad: () async {
        await ref.read(resourceListByClassifyIdVMProvider.notifier).loadMore();
        final isFinish = ref
            .read(resourceListByClassifyIdVMProvider.notifier)
            .checkIsFinish();

        refreshController.finishLoad(
            isFinish ? IndicatorResult.noMore : IndicatorResult.success, true);
      },
      controller: refreshController,
      child: MasonryGridView.builder(
        gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        mainAxisSpacing: 12.w,
        crossAxisSpacing: 8.w,
        // controller: _scrollController,
        // primary: true,
        itemCount: AdUtils.withAdLength(items.length, interval: interval),
        shrinkWrap: true,

        itemBuilder: (BuildContext context, int index) {
          final model = AdUtils.modelByBuildIndex(index,
              models: items, interval: interval, place: place);
          if (model is ResourceCellModel) {
            return ResourceCellView(resource: model);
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
