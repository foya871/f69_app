import 'package:easy_refresh/easy_refresh.dart';
import 'package:f69_app/components/base_refresh/base_refresh_simple_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../components/easy_button.dart';
import '../../../../components/grid_view/heighted_grid_view.dart';
import '../../../../components/short_widget/jhs_collection_small_cell.dart';
import '../../../../components/short_widget/video_base_cell.dart';
import '../../../../utils/extension.dart';
import '../../controllers/jhs/jhs_detail_page_controller.dart';

class JhsDetailPage extends GetView<JhsDetailPageController> {
  const JhsDetailPage({super.key});

  AppBar _buildAppBar() => AppBar(title: const Text('聚划算'));

  Widget _buildTop() {
    return Obx(() => JhsCollectionSmallCell(info: controller.collection.value));
  }

  Widget _buildDivider() {
    return Divider(height: 1.w, color: Styles.color.whiteDivider)
        .basePaddingVertical;
  }

  Widget _buildSliverVideos() {
    return Obx(
      () => HeightedGridView.sliver(
        crossAxisCount: 2,
        itemCount: controller.data.length,
        itemBuilder: (_, index) {
          return VideoBaseCell(
            video: controller.data[index],
            width: 147.w,
            imageHeight: 86.w,
            showVideoTypeBanner: false,
          );
        },
        rowSepratorBuilder: (context, index) => SizedBox(height: 10.w),
        noData: controller.dataInited,
      ),
    );
  }

  Widget _buildBuyButton() => Obx(() {
        final hasBuy = controller.hasBuy.value;
        final text = hasBuy ? '已购买' : '立即购买';
        final onTap = !hasBuy ? controller.onBuy : null;
        return EasyButton(
          text,
          textStyle: TextStyle(
            color: Styles.color.whiteText,
            fontWeight: FontWeight.bold,
            fontSize: Styles.fontSize.sm,
          ),
          width: 96.w,
          height: 36.w,
          borderRadius: Styles.borderRaidus.xl,
          backgroundColor: Styles.color.primaryPink,
          onTap: onTap,
        );
      });

  Widget _buildBottomBuy(double height) {
    return Obx(() {
      final price = controller.collection.value.priceText;
      return Container(
        color: Styles.color.lightBgColor,
        alignment: Alignment.topCenter,
        height: height,
        child: Padding(
          padding: EdgeInsets.only(left: 10.w, right: 10.w, top: 10.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '价格：$price金币',
                style: TextStyle(
                  color: Styles.color.whiteText,
                  fontSize: Styles.fontSize.m,
                  fontWeight: FontWeight.bold,
                ),
              ).paddingLeft(10.w),
              _buildBuyButton(),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildContent(double height) {
    return Container(
      height: height,
      padding: EdgeInsets.only(left: 15.w, top: 10.w, right: 15.w),
      child: Container(
        padding: EdgeInsets.only(left: 15.w, top: 13.w, right: 15.w),
        decoration: BoxDecoration(
          color: Styles.color.lightBgColor,
          borderRadius: Styles.borderRaidus.l,
        ),
        child: CustomScrollView(
          slivers: [
            const HeaderLocator.sliver(clearExtent: false),
            _buildTop().sliver,
            _buildDivider().sliver,
            _buildSliverVideos(),
            const FooterLocator.sliver(clearExtent: false),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(double topHeight) {
    final bottomHeight = 53.w + ScreenUtil().bottomBarHeight;
    final contentHeight = 1.sh - bottomHeight - topHeight - 7.w;
    return Stack(
      children: [
        Column(children: [_buildContent(contentHeight)]),
        Positioned.fill(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: _buildBottomBuy(bottomHeight),
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final appBar = _buildAppBar();
    final topHeight =
        appBar.preferredSize.height + ScreenUtil().statusBarHeight;
    return Scaffold(
      appBar: appBar,
      body: BaseRefreshSimpleWidget(
        controller,
        useRefreshLocator: true,
        child: _buildBody(topHeight),
      ),
    );
  }
}
