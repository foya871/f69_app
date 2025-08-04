/*
 * @Author: ziqi jhzq12345678
 * @Date: 2025-01-04 17:59:19
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2025-01-06 16:38:12
 * @FilePath: /f69_app/lib/src/modules/game_list_by_collection/game_list_by_collection.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:easy_refresh/easy_refresh.dart';
import 'package:f69_app/components/ad_banner/universal_banner.dart';

import 'package:f69_app/components/game_cell/game_cell.dart';

import 'package:f69_app/models/game_cell_model/game_cell_model.dart';
import 'package:f69_app/providers/game/collection/collection.dart';
import 'package:f69_app/providers/game/game_list/game_list.dart';
import 'package:f69_app/utils/ad_utils.dart';
import 'package:f69_app/utils/enum.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class GameListByCollectionView extends ConsumerStatefulWidget {
  const GameListByCollectionView({
    super.key,
  });

  @override
  ConsumerState<GameListByCollectionView> createState() =>
      _GameListByCollectionViewState();
}

class _GameListByCollectionViewState
    extends ConsumerState<GameListByCollectionView> {
  final refreshController = EasyRefreshController();

  @override
  void initState() {
    final id = ref.read(gameCollectionIdVMProvider);

    if (id != 0) {
      ref.read(gameListViewByCollectionIdVMProvider.notifier).init(id);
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
    final items = ref.watch(gameListViewByCollectionIdVMProvider);
    const place = AdPlaceNameEnum.INDEX_RECOMMEND;
    final interval = AdUtils.interval(place);
    return EasyRefresh(
      onRefresh: () async {
        await ref.read(gameListViewByCollectionIdVMProvider.notifier).refresh();

        final isFinish = ref
            .read(gameListViewByCollectionIdVMProvider.notifier)
            .checkIsFinish();

        refreshController.finishLoad(
            isFinish ? IndicatorResult.noMore : IndicatorResult.success, true);
      },
      onLoad: () async {
        await ref
            .read(gameListViewByCollectionIdVMProvider.notifier)
            .loadMore();
        final isFinish = ref
            .read(gameListViewByCollectionIdVMProvider.notifier)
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
        itemCount: AdUtils.withAdLength(items.length, interval: interval),
        shrinkWrap: false,
        itemBuilder: (BuildContext context, int index) {
          final model = AdUtils.modelByBuildIndex(index,
              models: items, interval: interval, place: place);
          if (model is GameCellModel) {
            return GameCellView(game: model);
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
