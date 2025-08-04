import 'package:chewie/chewie.dart';
import 'package:f69_app/views/player/views/av_player_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../components/base_page/base_loading_widget.dart';
import '../../../../components/countdown/two_row_countdown.dart';
import '../../../../components/easy_button.dart';
import '../../../../components/short_widget/flash_sale_goods_cell.dart';
import '../../../../utils/color.dart';
import '../../../../utils/extension.dart';
import '../../controllers/flash_sale/flash_sale_detail_page_controller.dart';

class FlashSaleDetailPage extends GetView<FlashSaleDetailPageController> {
  const FlashSaleDetailPage({super.key});

  Widget _buildBack() {
    return Positioned(
      left: 10.w,
      top: 10.w,
      width: 22.w,
      height: 22.w,
      child: GestureDetector(
        onTap: () {
          if (Get.width > Get.height) {
            SystemChrome.setPreferredOrientations([
              DeviceOrientation.portraitUp,
            ]);
          } else {
            Get.back();
          }
        },
        child: const Icon(
          Icons.arrow_back_ios_new,
          size: 22,
          color: Colors.white,
        ),
      ),
    );
  }

  _buildWebPlayer() {
    final webInitalized = controller.playerVC != null &&
        controller.chewieController != null &&
        controller.playerVC?.value.isInitialized == true;
    if (!webInitalized) return const AvPlayerLoading();
    return Chewie(controller: controller.chewieController!);
  }

  Widget _buildPlayerBox() {
    final w = Get.width;
    return Positioned.fill(
      child: SizedBox(
        width: w,
        height: w * 9 / 16,
        child: _buildWebPlayer(),
      ),
    );
  }

  Widget _permissionUI() {
    if (!controller.permission) return const SizedBox.shrink();
    return Positioned.fill(
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            right: 0,
            bottom: 0,
            child: Container(
              color: const Color.fromRGBO(0, 0, 0, 0.6),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "本片为独家合作视频",
                    style: kTextStyle(
                      Colors.white,
                      fontsize: 15,
                    ),
                  ),
                  SizedBox(height: 5.w),
                  Text(
                    "需超级VIP会员或抢购付费观看",
                    style: kTextStyle(
                      Colors.white,
                      fontsize: 15,
                    ),
                  ),
                  SizedBox(height: 18.w),
                  EasyButton(
                    "立即试看",
                    borderRadius: BorderRadius.circular(18),
                    height: 36,
                    width: 104,
                    backgroundColor: COLOR.hexColor("#eb29c6"),
                    textStyle: kTextStyle(Colors.white,
                        fontsize: 14, weight: FontWeight.w500),
                    onTap: () {
                      controller.setPermission(false);
                    },
                  ),
                ],
              ),
            ),
          ),
          _buildBack(),
        ],
      ),
    );
  }

  Widget _buildHead() => GetBuilder<FlashSaleDetailPageController>(
        autoRemove: false,
        id: FlashSaleDetailPageController.builderIdVideo,
        builder: (_) {
          final w = Get.width;
          final h = (9 / 16.0) * w;
          return SizedBox(
            width: w,
            height: h,
            child: Stack(
              children: [
                _buildPlayerBox(),
                _permissionUI(),
              ],
            ),
          );
        },
      );

  Widget _buildTitle() {
    return Text(
      controller.info.video?.title ?? '',
      maxLines: 3,
      style: TextStyle(
        color: Styles.color.whiteText,
        fontSize: Styles.fontSize.sm,
        overflow: TextOverflow.ellipsis,
        height: 1.6,
      ),
    );
  }

  Widget _buildMiaoShaJia() => FlashSaleCommon.buildMiaoShaJia();

  Widget _buildNowPrice() =>
      FlashSaleCommon.buildFlashSalePrice(controller.info.flashSalePriceText);

  Widget _buildRawPrice() =>
      FlashSaleCommon.buildRawPrice(controller.info.priceText);

  Widget _buildSaleProgress() => FlashSaleCommon.buildSaleProgress(
        controller.info.progress,
        width: 300.w,
        minHeight: 10.w,
      );

  Widget _buildRemainCount() =>
      FlashSaleCommon.buildRemainCount(controller.info.remaining);

  Widget _buildZhengDianMiaoSha() =>
      FlashSaleCommon.buildZhengDianMiaoSha(width: 67.6.w, height: 16.2.w);

  Widget _buildJuJieShu() => FlashSaleCommon.buildJuJieShu();

  Widget _buildCountdown() => TwoRowCountdown(
        key: UniqueKey(),
        duration: controller.info.remainDuration,
        digitBgBorderRadius: Styles.borderRaidus.m,
        digitStyle: TextStyle(
          color: Styles.color.whiteText,
          fontSize: Styles.fontSize.l,
          fontWeight: FontWeight.bold,
        ),
      );

  Widget _buildCountdownBlock() {
    return Container(
      height: 186.w,
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 26.w),
      decoration: BoxDecoration(
        color: Styles.color.bgColor,
        borderRadius: Styles.borderRaidus.m,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildZhengDianMiaoSha(),
          SizedBox(height: 10.w),
          _buildJuJieShu(),
          SizedBox(height: 16.w),
          SizedBox(
            height: 68.w,
            child: _buildCountdown(),
          )
        ],
      ),
    );
  }

  Widget _buildContent(double height) {
    final middle = Container(
      margin: EdgeInsets.only(top: 18.w, left: 15.w, right: 15.w),
      padding:
          EdgeInsets.only(left: 15.w, right: 15.w, top: 23.w, bottom: 27.w),
      decoration: BoxDecoration(
        color: Styles.color.lightBgColor,
        borderRadius: Styles.borderRaidus.m,
      ),
      child: Column(
        children: [
          _buildTitle(),
          SizedBox(height: 22.w),
          Container(
            alignment: Alignment.center,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildMiaoShaJia(),
                _buildNowPrice(),
                _buildRawPrice(),
              ].joinWidth(6.w),
            ),
          ),
          SizedBox(height: 20.w),
          _buildSaleProgress(),
          SizedBox(height: 10.w),
          _buildRemainCount().center,
          SizedBox(height: 30.w),
          _buildCountdownBlock(),
        ],
      ),
    );
    return SizedBox(
      height: height,
      child: SingleChildScrollView(
        child: Column(
          children: [
            _buildHead(),
            middle,
          ],
        ),
      ),
    );
  }

  Widget _buildButton(String text,
      {required Gradient gradient, required VoidCallback onTap}) {
    final style =
        TextStyle(color: Styles.color.whiteText, fontSize: Styles.fontSize.sm);
    return EasyButton(
      text,
      width: 154.w,
      height: 40.w,
      borderRadius: Styles.borderRaidus.xxl,
      backgroundGradient: gradient,
      textStyle: style,
      onTap: onTap,
    );
  }

  Widget _buildFixedButton(double height) {
    return Container(
      color: Styles.color.lightBgColor,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 6.w),
      height: height,
      alignment: Alignment.topCenter,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildButton(
            '购买超级VIP会员',
            gradient: Styles.gradient.lightToDeepYellow,
            onTap: controller.onBuyVip,
          ),
          _buildButton(
            '秒杀价${controller.info.flashSalePriceText}金币抢购',
            gradient: Styles.gradient.lightToDeepPink,
            onTap: controller.onBuyByGold,
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    final webHeight = GetPlatform.isWeb ? 20.w : 0;
    final bottomHeight = 50.w + ScreenUtil().bottomBarHeight + webHeight;
    final contentHeight = 1.sh - bottomHeight - ScreenUtil().statusBarHeight;
    return Stack(
      children: [
        Column(children: [_buildContent(contentHeight)]),
        Positioned.fill(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: _buildFixedButton(bottomHeight),
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Scaffold(
        body: controller.obx(
          (_) => _buildBody(),
          onLoading: const BaseLoadingWidget(),
          onError: (_) => const SizedBox.shrink(),
        ),
      ),
    );
  }
}
