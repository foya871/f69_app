import '../../../../assets/styles.dart';
import '../../../../components/base_refresh/base_refresh_widget.dart';
import '../../../../components/easy_button.dart';
import '../../../../components/shapes/sharp_rectangle_widget.dart';
import '../../../../components/countdown/one_row_countdown.dart';
import '../../../../components/short_widget/flash_sale_goods_cell.dart';
import '../../controllers/flash_sale/flash_sale_page_controller.dart';
import '../../../../utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FlashSalePage extends GetView<FlashSalePageController> {
  const FlashSalePage({super.key});

  AppBar _buildAppBar() => AppBar(title: const Text('整点秒杀'));

  Widget _buildCountdown() {
    return Obx(
      () {
        final ongoing = controller.ongoingSession;
        if (ongoing == null) {
          return const SizedBox.shrink();
        }
        final row = Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            FlashSaleCommon.buildZhengDianMiaoSha(width: 67.6.w, height: 17.w),
            Row(
              children: [
                FlashSaleCommon.buildJuJieShu().paddingRight(4.w),
                OneRowCountdown(
                  key: UniqueKey(),
                  duration: ongoing.remainDuration,
                ),
              ],
            )
          ],
        ).paddingHorizontal(10.w);

        return Container(
          height: 38.w,
          decoration: BoxDecoration(gradient: Styles.gradient.lightToDeepPink),
          child: row,
        );
      },
    );
  }

  Widget _buildButton({
    required String title,
    required String subTitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final titleStyle = TextStyle(
      color: Styles.color.whiteText,
      fontSize: Styles.fontSize.m,
      fontWeight: FontWeight.bold,
    );
    final subTitleStyle = TextStyle(
      color: Styles.color.whiteText,
      fontSize: Styles.fontSize.s,
    );
    final content = Column(
      children: [
        Text(title, style: titleStyle),
        Text(subTitle, style: subTitleStyle)
      ],
    );
    final width = 162.w;
    if (isSelected) {
      return SharpRectangleWidget(
        radius: Styles.radius.s,
        child: Container(
          width: width,
          height: 52.w,
          decoration: BoxDecoration(gradient: Styles.gradient.lightToDeepPink),
          child: EasyButton.child(content, onTap: onTap),
        ),
      );
    } else {
      return EasyButton.child(
        content,
        width: width,
        height: 47.w,
        backgroundColor: Styles.color.lightBgColor,
        borderRadius: Styles.borderRaidus.m,
        onTap: onTap,
      );
    }
  }

  Widget _buildButtonRow() {
    return Obx(
      () {
        final ongoing = controller.ongoingSession;
        final finsihed = controller.finishedSession;
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (finsihed != null)
              _buildButton(
                title: finsihed.HHnn,
                subTitle: '${finsihed.mmdd} 已结束',
                isSelected: controller.isSelected(finsihed),
                onTap: () => controller.onChangeSelected(finsihed.sessionId),
              ),
            if (ongoing != null)
              _buildButton(
                title: ongoing.HHnn,
                subTitle: '${ongoing.mmdd} 抢购中',
                isSelected: controller.isSelected(ongoing),
                onTap: () => controller.onChangeSelected(ongoing.sessionId),
              ),
          ],
        );
      },
    );
  }

  Widget _buildSliverGoods(double padding) {
    return Obx(
      () {
        final session = controller.selectedSession;
        if (session == null) {
          return const SizedBox.shrink().sliver;
        }
        if (session.goodsList.isEmpty) {
          return const SizedBox.shrink().sliver;
        }
        return SliverList.separated(
          separatorBuilder: (context, index) => SizedBox(height: 10.w),
          itemCount: session.goodsList.length,
          itemBuilder: (_, index) {
            final goods = session.goodsList[index];
            return FlashSaleGoodsCell(goods: goods, session: session)
                .paddingHorizontal(padding);
          },
        );
      },
    );
  }

  Widget _buildBody() {
    final tabPadding = 15.w;
    return CustomScrollView(
      slivers: [
        _buildCountdown().sliver,
        SizedBox(height: 10.w).sliver,
        _buildButtonRow().paddingHorizontal(tabPadding).sliver,
        SizedBox(height: 10.w).sliver,
        _buildSliverGoods(tabPadding),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: BaseRefreshWidget(
        controller,
        enableLoad: false,
        child: _buildBody(),
      ),
    );
  }
}
