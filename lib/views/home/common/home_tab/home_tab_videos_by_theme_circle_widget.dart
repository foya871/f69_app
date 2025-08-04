import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/ad_banner/ad_banner.dart';
import '../../../../components/base_refresh/base_refresh_share_tab_widget.dart';
import '../../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_data_sliver_list.dart';
import '../../../../components/short_widget/theme_circle_cell.dart';
import '../../../../components/short_widget/video_base_or_ad_cell.dart';
import '../../../../model/video_base_model.dart';
import '../../../../utils/ad_utils.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import 'home_tab_base_widget.dart';
import 'home_tab_videos_by_theme_circle_controller.dart';

class HomeTabVideosByThemeCircleWidget extends HomeTabBaseWidget {
  const HomeTabVideosByThemeCircleWidget(
      {super.key, required super.controllerTag});

  Widget _buildThemes(HomeTabVideosByThemeCircleController _) => Obx(() {
        if (!_.currentTabKeyInited) {
          return const SizedBox.shrink();
        }
        final themes = _.themes;
        final currentTabKey = _.getCurrentTabKey<BaseRefreshTabIndexKey>();

        return SizedBox(
          height: 80.w,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: themes.length,
            itemBuilder: (context, index) {
              return ThemeCircleCell.selectable(
                model: themes[index],
                selected: currentTabKey.index == index,
                onTap: () => _.onTapTheme(index),
              );
            },
            separatorBuilder: (context, index) => SizedBox(width: 20.w),
          ),
        );
      });

  Widget _buildSilverVideoList(HomeTabVideosByThemeCircleController _) =>
      Obx(() {
        if (!_.currentTabKeyInited) {
          return const SizedBox.shrink().sliver;
        }
        if (_.themes.isEmpty) {
          return const NoData.empty().sliver;
        }
        final videos = _.getCurrentData<VideoBaseModel>();
        const place = AdPlaceNameEnum.INDEX_RECOMMEND;
        final interval = AdUtils.interval(place);
        return NoDataSliverList.separated(
          itemCount: AdUtils.withAdLength(videos.length, interval: interval),
          itemBuilder: (ctx, index) {
            final model = AdUtils.modelByBuildIndex(index,
                models: videos, interval: interval, place: place);
            return VideoBaseOrAdCell.userBig(model);
          },
          separatorBuilder: (_, __) => 12.verticalSpace,
          noData: _.currentDataInited,
        );
      });

  Widget _buildBody() {
    final _ =
        Get.find<HomeTabVideosByThemeCircleController>(tag: controllerTag);

    return BaseRefreshShareTabWidget.builder(
      _,
      childBuilder: (context, physics) {
        return CustomScrollView(
          physics: physics,
          slivers: [
            SizedBox(height: 10.w).sliver,
            const AdBanner(adress: AdPlaceNameEnum.INDEXBANNER).sliver,
            SizedBox(height: 10.w).sliver,
            _buildThemes(_).sliver,
            SizedBox(height: 20.w).sliver,
            _buildSilverVideoList(_).sliverPaddingRight(10.w),
          ],
        );
      },
    ).paddingLeft(10.w);
  }

  @override
  Widget build(BuildContext context) => _buildBody();
}
