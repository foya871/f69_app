import 'package:easy_refresh/easy_refresh.dart';
import 'package:f69_app/components/game_cell/game_cell.dart';
import 'package:f69_app/providers/game/game_search/game_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class GameSearchResultView extends ConsumerStatefulWidget {
  const GameSearchResultView({super.key, required this.keyword});

  final String keyword;

  @override
  ConsumerState<GameSearchResultView> createState() =>
      _GameSearchResultViewState();
}

class _GameSearchResultViewState extends ConsumerState<GameSearchResultView> {
  final refreshController = EasyRefreshController();

  @override
  void initState() {
    ref.read(gameSearchVMProvider.notifier).init(widget.keyword);
    super.initState();
  }

  @override
  void dispose() {
    refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(gameSearchVMProvider);

    return EasyRefresh(
      onRefresh: () async {
        await ref.read(gameSearchVMProvider.notifier).refresh();
      },
      onLoad: () async {
        await ref.read(gameSearchVMProvider.notifier).loadMore();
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
        itemCount: items.length,
        shrinkWrap: true,
        // physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (BuildContext context, int index) {
          return GameCellView(game: items[index]);
        },
      ),
    );
  }
}
