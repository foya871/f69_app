import 'package:f69_app/components/base_refresh/base_refresh_widget.dart';
import 'package:f69_app/components/game_cell/game_cell.dart';
import 'package:f69_app/components/product_cell/product_cell.dart';
import 'package:f69_app/components/short_widget/video_base_cell.dart';
import 'package:f69_app/model/video_base_model.dart';
import 'package:f69_app/models/product_cell_model/product_cell_model.dart';
import 'package:f69_app/views/community/views/community_cell.dart';
import 'package:f69_app/views/mine/frontpage/controller/mine_purchases_dynamic_controller.dart';
import 'package:f69_app/views/mine/frontpage/controller/mine_purchases_game_controller.dart';
import 'package:f69_app/views/mine/frontpage/controller/mine_purchases_product_controller.dart';
import 'package:f69_app/views/mine/frontpage/controller/mine_purchases_video_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../model/community/community_model.dart';
import '../../../models/game_cell_model/game_cell_model.dart';

class MinePurchasesPage extends StatelessWidget {
  final index;

  const MinePurchasesPage({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    if (index == 0) {
      final controller = Get.find<MinePurchasesVideoController>();
      return BaseRefreshWidget(
        controller,
        child: PagedGridView<int, VideoBaseModel>(
          padding: EdgeInsets.only(top: 10.w, left: 10.w, right: 10.w),
          addAutomaticKeepAlives: true,
          pagingController: controller.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) =>
                VideoBaseCell.small(video: item),
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 4.w,
              crossAxisSpacing: 8.w,
              crossAxisCount: 2,
              childAspectRatio: 167 / 120),
        ),
      );
    }
    if (index == 1) {
      final controller = Get.find<MinePurchasesDynamicController>();
      return BaseRefreshWidget(
        controller,
        child: PagedListView<int, CommunityModel>(
          padding: EdgeInsets.only(top: 10.w, left: 10.w, right: 10.w),
          addAutomaticKeepAlives: true,
          pagingController: controller.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) => CommunityCell(data: item),
          ),
        ),
      );
    }
    if (index == 2) {
      final controller = Get.find<MinePurchasesGameController>();
      return BaseRefreshWidget(
        controller,
        child: PagedGridView<int, GameCellModel>(
          padding: EdgeInsets.only(top: 10.w, left: 10.w, right: 10.w),
          addAutomaticKeepAlives: true,
          pagingController: controller.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<GameCellModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) => GameCellView(game: item),
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 4.w,
              crossAxisSpacing: 8.w,
              crossAxisCount: 2,
              childAspectRatio: 162 / 120),
        ),
      );
    }
    if (index == 3) {
      final controller = Get.find<MinePurchasesProductController>();
      return BaseRefreshWidget(
        controller,
        child: PagedGridView<int, ProductCellModel>(
          padding: EdgeInsets.only(top: 10.w, left: 10.w, right: 10.w),
          addAutomaticKeepAlives: true,
          pagingController: controller.pagingControllers,
          builderDelegate: PagedChildBuilderDelegate<ProductCellModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) =>
                ProductCellView(product: item),
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 4.w,
              crossAxisSpacing: 8.w,
              crossAxisCount: 2,
              childAspectRatio: 173 / 310),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}
