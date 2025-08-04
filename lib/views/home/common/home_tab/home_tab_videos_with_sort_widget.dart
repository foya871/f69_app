import 'package:f69_app/generate/app_image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../components/ad_banner/ad_banner.dart';
import '../../../../components/app_bar/fixed_height_sliver_app_bar.dart';
import '../../../../components/base_refresh/base_refresh_share_tab_widget.dart';
import '../../../../components/grid_view/heighted_grid_view.dart';
import '../../../../components/short_widget/video_base_or_ad_cell.dart';
import '../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../model/video_base_model.dart';
import '../../../../utils/ad_utils.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import 'home_tab_base_widget.dart';
import 'home_tab_videos_with_sort_controller.dart';

abstract class HomeTabVideosWithSortWidget<
    T extends HomeTabVideosWithSortController> extends HomeTabBaseWidget {
  const HomeTabVideosWithSortWidget({super.key, required super.controllerTag});

  Widget _buildLayoutButton(T _) => TextButton(
        onPressed: _.onToogleLayout,
        child: Row(
          children: [
            Obx(
              () => Image.asset(
                _.smallLayout.value ? AppImagePath.images_icons_layout4 : AppImagePath.images_icons_layout2,
                width: 14.w,
                height: 14.w,
              ),
            ),
            SizedBox(width: 5.w),
            Text(
              '切换',
              style: TextStyle(
                color: Styles.color.greyWhiteText,
                fontSize: Styles.fontSize.m,
              ),
            ),
          ],
        ),
      );

  Widget _buildSliverTabBarRow(T _) {
    final tabs = HomeTabVideosWithSortController.sortTabs
        .map((e) => Tab(text: e))
        .toList();

    return FixedHeightSliverAppBar(
      height: 50,
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TabBar(
            controller: _.tabController,
            tabs: tabs,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            labelPadding: EdgeInsets.symmetric(horizontal: 10.w),
            indicator: EasyFixedIndicator(
              color: Styles.color.primaryPink,
              width: 18.w,
              height: 3.w,
              borderRadius: Styles.borderRadius.xs,
            ),
            indicatorPadding: EdgeInsets.only(bottom: 6.w),
            dividerHeight: 0,
            labelColor: Styles.color.primaryPink,
            labelStyle: TextStyle(
              color: Styles.color.primaryPink,
              fontSize: Styles.fontSize.m,
              fontWeight: FontWeight.bold,
            ),
            unselectedLabelColor: Styles.color.greyWhiteText,
            unselectedLabelStyle: TextStyle(
              color: Styles.color.greyBlackText,
              fontSize: Styles.fontSize.m,
            ),
          ),
          _buildLayoutButton(_).paddingRight(10.w),
        ],
      ),
    );
  }

  Widget _buildSliverVideos(T _) {
    return Obx(() {
      final videos = _.getCurrentData<VideoBaseModel>();
      EdgeInsets padding = EdgeInsets.symmetric(horizontal: 10.w);
      final useSmallLayout = _.smallLayout.value;
      const place = AdPlaceNameEnum.INDEX_RECOMMEND;
      final interval = AdUtils.interval(place);
      return SliverPadding(
        padding: padding,
        sliver: HeightedGridView.sliver(
          crossAxisCount: useSmallLayout ? 2 : 1,
          itemCount: AdUtils.withAdLength(videos.length, interval: interval),
          itemBuilder: (_, index) {
            final model = AdUtils.modelByBuildIndex(index,
                models: videos, interval: interval, place: place);
            return useSmallLayout
                ? VideoBaseOrAdCell.small(model)
                : VideoBaseOrAdCell.big(model);
          },
          rowSepratorBuilder: (context, index) => SizedBox(height: 12.w),
          noData: _.currentDataInited,
        ),
      );
    });
  }

  Widget? buildSliverHeader();
  T get controller => Get.find<T>(tag: controllerTag);

  Widget _buildBody() {
    final _ = controller;
    final header = buildSliverHeader();
    return BaseRefreshShareTabWidget.builder(
      _,
      enableScorllController: true,
      childBuilder: (ctx, physics) {
        return CustomScrollView(
          physics: physics,
          controller: _.scrollController,
          slivers: [
            const AdBanner.index().baseMarginHorizontal.sliver,
            SizedBox(height: 10.w).sliver,
            if (header != null) header,
            _buildSliverTabBarRow(_),
            SizedBox(height: 10.w).sliver,
            _buildSliverVideos(_),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) => _buildBody();
}
