import 'package:f69_app/generate/app_image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../assets/styles.dart';
import '../../model/flashsale/flash_sale_models.dart';
import '../../routes/routes.dart';
import '../../utils/enum.dart';
import '../../utils/extension.dart';
import '../ImageView.dart';
import '../easy_button.dart';

abstract class FlashSaleCommon {
  static Widget buildZhengDianMiaoSha({
    required double width,
    required double height,
  }) =>
      Image.asset(AppImagePath.flashsale_zheng_dian_miao_sha, width: width, height: height);

  static Widget buildJuJieShu({double? fontSize}) => Text(
        '距结束',
        style: TextStyle(
          color: Styles.color.whiteText,
          fontSize: fontSize ?? Styles.fontSize.sm,
          fontWeight: FontWeight.bold,
        ),
      );

  static Widget buildMiaoShaJia({double? fontSize}) {
    return Container(
      padding: EdgeInsets.only(left: 6.w, right: 6.w, top: 1.w, bottom: 1.w),
      decoration: BoxDecoration(
        borderRadius: Styles.borderRaidus.s,
        gradient: Styles.gradient.lightToDeepPink,
      ),
      child: Text(
        '秒杀价',
        style: TextStyle(
          color: Styles.color.whiteText,
          fontSize: fontSize ?? Styles.fontSize.s,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  static Widget buildFlashSalePrice(String text, {double? fontSize}) {
    return Text(
      '$text金币',
      style: TextStyle(
        color: Styles.color.primaryPink,
        fontSize: fontSize ?? Styles.fontSize.sm,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  static Widget buildRawPrice(String text, {double? fontSize}) {
    return Text(
      '原价:$text金币',
      style: TextStyle(
        color: Styles.color.greyWhiteText,
        fontSize: fontSize ?? Styles.fontSize.s,
        decoration: TextDecoration.lineThrough,
        decorationColor: Styles.color.greyBlackText,
        // decorationStyle: TextDecorationStyle.double,
        decorationThickness: 2.w,
      ),
    );
  }

  static Widget buildSaleProgress(int progress,
      {required double width, double? minHeight}) {
    double value = progress / 100.0;
    if (value > 1) value = 1.0;
    if (value < 0) value = 0.0;
    return Stack(
      children: [
        SizedBox(
          width: width,
          child: LinearProgressIndicator(
            backgroundColor: Styles.color.whiteTextBg,
            color: Styles.color.primaryPink,
            minHeight: minHeight ?? 10.w,
            value: value,
            borderRadius: Styles.borderRaidus.m,
          ),
        ),
        Positioned.fill(
            child: Center(
          child: Text(
            '$progress%',
            style: TextStyle(
              color: Styles.color.whiteText,
              fontSize: Styles.fontSize.xxs,
            ),
          ),
        ))
      ],
    );
  }

  static Widget buildRemainCount(int remaining, {double? fontSize}) {
    return Text(
      '剩余:$remaining',
      style: TextStyle(
        color: Styles.color.whiteText,
        fontSize: fontSize ?? Styles.fontSize.s,
      ),
    );
  }
}

class FlashSaleGoodsCell extends StatelessWidget {
  final FlashSaleGoodsModel goods;
  final FlashSaleSessionModel session;

  const FlashSaleGoodsCell({
    super.key,
    required this.goods,
    required this.session,
  });

  Widget _buildCover() {
    return ImageView(
      src: goods.cover,
      width: 150.w,
      height: 79.w,
      borderRadius: Styles.borderRaidus.s,
    );
  }

  Widget _buildTitle() => Text(
        goods.title,
        maxLines: 3,
        style: TextStyle(
          color: Styles.color.whiteText,
          fontSize: Styles.fontSize.sm,
          overflow: TextOverflow.ellipsis,
          height: 1.6,
        ),
      );

  Widget _buildTop() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [_buildCover(), SizedBox(width: 140.w, child: _buildTitle())],
    );
  }

  Widget _buildFlashSalePrice() =>
      FlashSaleCommon.buildFlashSalePrice(goods.flashSalePriceText);
  Widget _buildRawPrice() => FlashSaleCommon.buildRawPrice(goods.priceText);
  Widget _buildSaleProgress() => FlashSaleCommon.buildSaleProgress(
        goods.progress,
        width: 100.w,
        minHeight: 10.w,
      );

  Widget _buildRemainCount() =>
      FlashSaleCommon.buildRemainCount(goods.remaining);

  Widget _buildBuyButton() {
    late final Widget child;
    Color? bgColor;
    Gradient? bgGradient;
    if (session.isOngoing) {
      if (goods.remaining > 0) {
        bgGradient = Styles.gradient.lightToDeepPink;
        child = Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Image.asset(AppImagePath.images_icons_lighting, width: 16.w, height: 16.w),
            Text(
              '马上抢',
              style: TextStyle(
                color: Styles.color.whiteText,
                fontSize: Styles.fontSize.sm,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ).onTap(() {
          if (goods.goodsType == FlashSaleGoodsTypeEnum.video) {
            Get.toFlashSaleDetail(id: goods.goodsId);
          } else if (goods.goodsType == FlashSaleGoodsTypeEnum.vip) {
            Get.toVip();
          }
        });
      } else {
        bgColor = Styles.color.whiteTextBg;
        child = Text(
          '已告罄',
          style: TextStyle(
            color: Styles.color.whiteText,
            fontSize: Styles.fontSize.sm,
            fontWeight: FontWeight.bold,
          ),
        );
      }
    } else {
      bgColor = Styles.color.whiteTextBg;
      child = Text(
        '已结束',
        style: TextStyle(
          color: Styles.color.whiteText,
          fontSize: Styles.fontSize.sm,
          fontWeight: FontWeight.bold,
        ),
      );
    }
    return EasyButton.child(
      child,
      width: 82.w,
      height: 40.w,
      borderRadius: Styles.borderRaidus.xxl,
      backgroundColor: bgColor,
      backgroundGradient: bgGradient,
    );
  }

  Widget _buildBottom() {
    return SizedBox(
      height: 44.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  FlashSaleCommon.buildMiaoShaJia(),
                  _buildFlashSalePrice(),
                  _buildRawPrice(),
                ].joinWidth(6.w),
              ),
              Row(
                children: [
                  _buildSaleProgress(),
                  _buildRemainCount(),
                ].joinWidth(6.w),
              )
            ],
          ),
          _buildBuyButton(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Styles.color.lightBgColor,
        borderRadius: Styles.borderRaidus.m,
      ),
      padding: EdgeInsets.all(12.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildTop(),
          SizedBox(height: 15.w),
          _buildBottom(),
        ],
      ),
    );
  }
}

// class FlashSaleGoodsCellController extends GetxController {
//   late final Timer _timer;

//   void _onTick() {}

//   @override
//   void onInit() {
//     _timer = Timer.periodic(const Duration(seconds: 1), (_) => _onTick);
//     super.onInit();
//   }

//   @override
//   void onClose() {
//     _timer.cancel();
//     super.onClose();
//   }
// }
