import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/ad_banner/ad_banner.dart';
import '../../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../components/no_more/no_data_sliver_list.dart';
import '../../../../components/short_widget/station_base_cell/station_base_or_ad_cell.dart';
import '../../../../utils/ad_utils.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import 'home_tab_base_widget.dart';
import 'home_tab_stations_general_controller.dart';

class HomeTabStationsGeneralWidget extends HomeTabBaseWidget {
  const HomeTabStationsGeneralWidget({super.key, required super.controllerTag});

  // 频道
  Widget _buildSliverStations(HomeTabStationsGeneralController _) {
    return Obx(() {
      final models = _.data;
      const place = AdPlaceNameEnum.INDEX_RECOMMEND;
      final interval = AdUtils.interval(place);
      return NoDataSliverList.separated(
        itemCount: AdUtils.withAdLength(models.length, interval: interval),
        itemBuilder: (ctx, index) {
          final model = AdUtils.modelByBuildIndex(index,
              models: models, interval: interval, place: place);
          return StationOrInsertAdCell(model).keepAlive;
        },
        separatorBuilder: (ctx, index) => SizedBox(height: 20.w),
        noData: _.dataInited,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<HomeTabStationsGeneralController>(tag: controllerTag);
    final List<Widget> children = [];
    children.add(const AdBanner(adress: AdPlaceNameEnum.INDEXBANNER).sliver);
    children.add(_buildSliverStations(_));

    return BaseRefreshSimpleWidget(
      _,
      child: CustomScrollView(
        slivers: children.joinSeperator(SizedBox(height: 10.w).sliver),
      ),
    ).baseMarginLtr;
  }
}
