import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../assets/styles.dart';
import '../../../components/base_page/base_error_widget.dart';
import '../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../components/base_refresh/base_refresh_tab_widget.dart';
import '../../../components/grid_view/heighted_grid_view.dart';
import '../../../components/short_widget/video_base_or_ad_cell.dart';
import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../model/video_base_model.dart';
import '../../../routes/routes.dart';
import '../../../utils/ad_utils.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import '../../../utils/extension.dart';
import '../../player/views/av_player_loading.dart';
import 'dou_yin_discover_controlller.dart';

class DouYinDiscoverTab extends GetView<DouYinDiscoverControlller> {
  const DouYinDiscoverTab({super.key});

  Widget _buildTabBar() => TabBar(
        tabs: controller.tabs.map((e) => Text(e.classifyTitle)).toList(),
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        indicator: EasyFixedIndicator(
          color: COLOR.themeSelectedColor,
          width: 18.w,
          height: 3.w,
          borderRadius: Styles.borderRadius.top(2.w),
        ),
        labelStyle: TextStyle(
          color: COLOR.white,
          fontSize: 15.w,
          fontWeight: FontWeight.w500,
        ),
        dividerColor: COLOR.transparent,
        unselectedLabelStyle: TextStyle(
          color: COLOR.white.withValues(alpha: 0.6),
          fontSize: 15.w,
        ),
        labelPadding: EdgeInsets.only(right: 20.w),
      );

  Widget _buildTabBarView() => TabBarView(
        children: controller.tabs.mapIndexed((i, e) {
          final tabKey = BaseRefreshTabIndexKey(i);
          return BaseRefreshTabWidget(
            controller,
            tabKey: tabKey,
            child: CustomScrollView(
              slivers: [
                Obx(
                  () {
                    final data = controller.getData<VideoBaseModel>(tabKey);
                    final dataInited = controller.dataInited(tabKey);
                    const adPlace = AdPlaceNameEnum.INVALID;
                    final interval = AdUtils.interval(adPlace);
                    return HeightedGridView.sliver(
                      crossAxisCount: 2,
                      itemCount: AdUtils.withAdLength(
                        data.length,
                        interval: interval,
                      ),
                      rowCrossAxisAlignment: CrossAxisAlignment.start,
                      itemBuilder: (ctx, i) {
                        final model = AdUtils.modelByBuildIndex(
                          i,
                          models: data,
                          interval: interval,
                          place: adPlace,
                        );

                        return VideoBaseOrAdCell.bigVertical(
                          model,
                          onTapVideo: () => Get.toShortVideoPlay(
                            data,
                            initId: data[i].videoId,
                          ),
                        );
                      },
                      rowSepratorBuilder: (ctx, i) => 12.verticalSpaceFromWidth,
                      noData: dataInited,
                    );
                  },
                )
              ],
            ),
          ).keepAlive;
        }).toList(),
      );

  Widget _buildBody() => DefaultTabController(
        length: controller.tabs.length,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 14.w,
          children: [
            _buildTabBar(),
            Expanded(child: _buildTabBarView()),
          ],
        ).marginHorizontal(14.w),
      );

  @override
  Widget build(BuildContext context) => controller.obx(
        (_) => _buildBody(),
        onLoading: const AvPlayerLoading(),
        onError: (error) => BaseErrorWidget(onTap: controller.fetchTags),
      );
}
