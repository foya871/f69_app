import 'package:collection/collection.dart';
import 'package:f69_app/components/base_refresh/base_refresh_tab_widget.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../components/grid_view/heighted_grid_view.dart';
import '../../../components/short_widget/video_base_cell.dart';
import '../../../utils/color.dart';
import 'short_tag_detail_page_controller.dart';

class ShortTagDetailPage extends GetView<ShortTagDetailPageController> {
  const ShortTagDetailPage({super.key});

  Widget _buildTabBar() => TabBar(
        tabs: controller.tabs.map((e) => Text(e)).toList(),
        indicatorColor: Colors.transparent,
        labelStyle: TextStyle(
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
          color: COLOR.white,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
          color: COLOR.white.withValues(alpha: 0.5),
        ),
        tabAlignment: TabAlignment.start,
        isScrollable: true,
        indicator: const BoxDecoration(),
        dividerColor: COLOR.transparent,
        dividerHeight: 0,
        labelPadding: EdgeInsets.only(right: 12.w),
      );

  Widget _buildList(BaseRefreshTabIndexKey tabKey) => BaseRefreshTabWidget(
        controller,
        tabKey: tabKey,
        child: CustomScrollView(
          slivers: [
            Obx(
              () {
                final data = controller.getData(tabKey);
                final dataInited = controller.dataInited(tabKey);
                return HeightedGridView.sliver(
                  crossAxisCount: 2,
                  itemCount: data.length,
                  itemBuilder: (ctx, i) =>
                      VideoBaseCell.bigVertical(video: data[i]),
                  noData: dataInited,
                  rowSepratorBuilder: (context, index) =>
                      12.verticalSpaceFromWidth,
                );
              },
            )
          ],
        ),
      );

  Widget _buildTabBarView() => TabBarView(
        children: controller.tabs
            .mapIndexed(
              (i, e) => _buildList(BaseRefreshTabIndexKey(i)).keepAlive,
            )
            .toList(),
      );

  AppBar _buildAppBar() => AppBar(
        title: Text('#${controller.tagsTitles}'),
        centerTitle: true,
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: _buildAppBar(),
        body: DefaultTabController(
          length: controller.tabs.length,
          child: Column(
            spacing: 12.w,
            children: [
              _buildTabBar().centerLeft,
              Expanded(child: _buildTabBarView()),
            ],
          ),
        ).marginHorizontal(14.w),
      );
}
