import 'package:f69_app/generate/app_image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../components/ad_banner/ad_banner.dart';
import '../../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../components/no_more/no_data_sliver_list.dart';
import '../../../../components/short_widget/blogger_portrait_cell.dart';
import '../../../../components/short_widget/station_base_cell/station_base_or_ad_cell.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/ad_utils.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import 'home_tab_base_widget.dart';
import 'home_tab_stations_blogger_controller.dart';

class HomeTabStationsBloggerWidget extends HomeTabBaseWidget {
  const HomeTabStationsBloggerWidget({super.key, required super.controllerTag});

  // 演员表
  Widget _buildBloggerList(HomeTabStationsBloggerController _) {
    final bloggers = _.bloggers;
    if (bloggers.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          mainAxisSize: MainAxisSize.max,
          children: [
            Text(
              '明星列表',
              style: TextStyle(
                color: Styles.color.whiteText,
                fontSize: Styles.fontSize.m,
                fontWeight: FontWeight.w600,
              ),
            ),
            Row(
              children: [
                Text(
                  '更多',
                  style: TextStyle(
                    color: Styles.color.greyWhiteText,
                    fontSize: Styles.fontSize.m,
                  ),
                ),
                Image.asset(
                  AppImagePath.images_icons_right_arrow,
                  width: 6.w,
                  height: 10.w,
                  color: Styles.color.greyWhiteText,
                ),
              ],
            ).onTap(() => Get.toNamed(Routes.starlist))
          ],
        ),
        SizedBox(height: 10.w),
        SizedBox(
          height: 78.w,
          width: 1.sw,
          child: ListView.separated(
            itemCount: bloggers.length,
            scrollDirection: Axis.horizontal,
            separatorBuilder: (_, index) => SizedBox(width: 14.w),
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            itemBuilder: (_, index) =>
                BloggerPortraitCell(blogger: bloggers[index]),
          ),
        ),
      ],
    );
  }

  // 频道
  Widget _buildSilverStations(HomeTabStationsBloggerController _) {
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
    final _ = Get.find<HomeTabStationsBloggerController>(tag: controllerTag);
    return BaseRefreshSimpleWidget(
      _,
      child: CustomScrollView(
        slivers: [
          const AdBanner(adress: AdPlaceNameEnum.INDEXBANNER).sliver,
          _buildBloggerList(_).sliver,
          _buildSilverStations(_),
        ].joinHeight(10.w, silver: true),
      ).baseMarginLtr,
    );
  }
}
