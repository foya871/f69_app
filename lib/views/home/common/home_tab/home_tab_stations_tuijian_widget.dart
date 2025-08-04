import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/ad_banner/ad_banner.dart';
import '../../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../components/no_more/no_data_sliver_list.dart';
import '../../../../components/short_widget/deduct_base_cell.dart';
import '../../../../components/short_widget/station_base_cell/station_base_or_ad_cell.dart';
import '../../../../services/app_service.dart';
import '../../../../utils/ad_utils.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import 'home_tab_base_widget.dart';
import 'home_tab_stations_tuijian_controller.dart';

class HomeTabStationsTuijianWidget extends HomeTabBaseWidget {
  const HomeTabStationsTuijianWidget({super.key, required super.controllerTag});

  // // 推荐的中间4个按钮
  // Widget _buildMiddleIcons(HomeTabStationsTuijianController _) {
  //   final width = 46.w;
  //   final height = 46.w;
  //   final textStyle = TextStyle(
  //     color: Styles.color.whiteText,
  //     fontSize: Styles.fontSize.m,
  //   );
  //   final gap = SizedBox(height: 10.w);
  //   return Padding(
  //     padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.w),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       children: [
  //         Column(
  //           children: [
  //             Image.asset(Assets.iconJuHuaSuan, width: width, height: height),
  //             gap,
  //             Text('聚划算', style: textStyle)
  //           ],
  //         ).onTap(() => Get.toNamed(Routes.jhs)),
  //         Column(
  //           children: [
  //             Image.asset(Assets.iconMiaoSha, width: width, height: height),
  //             gap,
  //             Text('秒杀', style: textStyle)
  //           ],
  //         ).onTap(() => Get.toNamed(Routes.flashSale)),
  //         Column(
  //           children: [
  //             Image.asset(Assets.iconCart, width: width, height: height),
  //             gap,
  //             Text('我的购买', style: textStyle),
  //           ],
  //         ).onTap(() => Get.toNamed(Routes.myPurchase)),
  //         Column(
  //           children: [
  //             Image.asset(Assets.iconAiOff, width: width, height: height),
  //             gap,
  //             Text('AI去衣', style: textStyle)
  //           ],
  //         ).onTap(() {
  //           if (Get.find<AppService>().aiEntrance.isMaintain) {
  //             AiMaintainDialog().show();
  //             return;
  //           }
  //           Get.toAiHome();
  //         })
  //       ],
  //     ),
  //   );
  // }

  // 频道
  Widget _buildSliverStations(HomeTabStationsTuijianController _) {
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
    final _ = Get.find<HomeTabStationsTuijianController>(tag: controllerTag);
    final List<Widget> children = [];
    children.add(const AdBanner.index().sliver);
    final deducts = Get.find<AppService>().deducts;
    if (deducts.isNotEmpty) {
      children.add(
        Obx(() => DeductBaseCell(deducts: deducts).sliver),
      );
    }
    // children.add(_buildMiddleIcons(_).sliver);
    children.add(
      GetBuilder<HomeTabStationsTuijianController>(
        tag: controllerTag,
        autoRemove: false,
        builder: (_) => _buildSliverStations(_),
      ),
    );

    return BaseRefreshSimpleWidget(
      _,
      child: CustomScrollView(
        slivers: children.joinSeperator(SizedBox(height: 10.w).sliver),
      ),
    ).baseMarginLtr;
  }
}
