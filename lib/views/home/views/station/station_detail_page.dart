import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../../components/base_refresh/base_refresh_tab_widget.dart';
import '../../../../components/grid_view/heighted_grid_view.dart';
import '../../../../components/no_more/no_data_list_view.dart';
import '../../../../components/short_widget/video_base_cell.dart';
import '../../../../utils/extension.dart';
import '../../controllers/station/station_detail_page_controller.dart';

class StationDetailPage extends GetView<StationDetailPageController> {
  const StationDetailPage({super.key});

  AppBar _buildAppBar() =>
      AppBar(title: Obx(() => Text(controller.stationName.value)));

  Widget _buildTabBar() {
    final _ = Get.find<StationDetailPageController>();
    final bborderRaidus = Styles.borderRaidus.xxl;
    return Container(
      height: 30.w,
      decoration: BoxDecoration(
        color: Styles.color.lightBgColor,
        borderRadius: bborderRaidus,
      ),
      child: TabBar(
        tabAlignment: TabAlignment.center,
        labelColor: Styles.color.blackText,
        labelStyle: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: Styles.fontSize.m,
        ),
        unselectedLabelColor: Styles.color.greyWhiteText,
        unselectedLabelStyle: TextStyle(fontSize: Styles.fontSize.m),
        indicator: BoxDecoration(
          color: Styles.color.primaryPink,
          borderRadius: bborderRaidus,
        ),
        indicatorWeight: 0,
        indicatorSize: TabBarIndicatorSize.tab,
        dividerHeight: 0,
        tabs: StationDetailPageController.sortTypeTabs
            .map((e) => Text(e.item1))
            .toList(),
      ),
    );
  }

  Widget _buildTabView(int index) {
    final tabKey = BaseRefreshTabIndexKey(index);
    final data = controller.getData(tabKey);
    return BaseRefreshTabWidget(
      controller,
      tabKey: tabKey,
      child: index == StationDetailPageController.latestIndex
          ? HeightedGridView(
              crossAxisCount: 2,
              itemCount: data.length,
              itemBuilder: (_, videoIndex) => VideoBaseCell.small(
                video: data[videoIndex],
              ),
              noData: controller.dataInited(tabKey),
            ).paddingHorizontal(10.w)
          : NoDataListView.separated(
              itemCount: data.length,
              itemBuilder: (_, videoIndex) => VideoBaseCell.bigSw(
                video: data[videoIndex],
              ),
              separatorBuilder: (_, videoIndex) => SizedBox(height: 10.w),
              noData: controller.dataInited(tabKey),
            ),
    );
  }

  Widget _buildTabViews() {
    return Obx(
      () => TabBarView(
        children: StationDetailPageController.sortTypeTabs
            .mapIndexed(
              (index, _) => _buildTabView(index).keepAlive,
            )
            .toList(),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        SizedBox(height: 10.w),
        _buildTabBar(),
        SizedBox(height: 10.w),
        Expanded(child: _buildTabViews()),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => DefaultTabController(
        length: StationDetailPageController.sortTypeTabs.length,
        initialIndex: StationDetailPageController.mostPlayedIndex,
        child: Scaffold(
          appBar: _buildAppBar(),
          body: _buildBody(),
        ),
      );
}
