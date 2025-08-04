import 'package:easy_refresh/easy_refresh.dart';
import 'package:f69_app/components/resource_cell/resource_cell.dart';
import 'package:f69_app/providers/resource/resource_search/resource_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class ResourceSearchResultView extends ConsumerStatefulWidget {
  const ResourceSearchResultView({super.key, required this.keyword});

  final String keyword;
  @override
  ConsumerState<ResourceSearchResultView> createState() =>
      _ResourceSearchResultViewState();
}

class _ResourceSearchResultViewState
    extends ConsumerState<ResourceSearchResultView> {
  final refreshController = EasyRefreshController();

  @override
  void initState() {
    ref.read(resourceSearchVMProvider.notifier).init(widget.keyword);
    super.initState();
  }

  @override
  void dispose() {
    refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(resourceSearchVMProvider);
    return EasyRefresh(
      onRefresh: () async {
        await ref.read(resourceSearchVMProvider.notifier).refresh();
      },
      onLoad: () async {
        await ref.read(resourceSearchVMProvider.notifier).loadMore();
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
          return ResourceCellView(resource: items[index]);
        },
      ),
    );
  }
}
