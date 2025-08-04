import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/models/product_order_cell_model/product_order_cell_model.dart';
import 'package:f69_app/providers/product/product_orders/product_orders.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/views/products/product_detil_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

class ProductOrderCellView extends ConsumerWidget {
  const ProductOrderCellView({super.key, required this.orderInfo});

  final ProductOrderCellModel orderInfo;

  void _confirm(WidgetRef ref) async {
    SmartDialog.showLoading(msg: '确认收货...');
    await ref
        .read(productOrdersViewModelProvider.notifier)
        .arrived(orderInfo.tradeNo!);
    SmartDialog.dismiss();
    SmartDialog.showLoading(msg: '确认成功...');

    ref
        .read(productOrdersViewModelProvider.notifier)
        .updateOrderArrived(orderInfo.tradeNo!);
    SmartDialog.dismiss();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orderArrivedAssets = orderInfo.isArrived == true
        ? AppImagePath.images_bg_order_arrived_1
        : AppImagePath.images_bg_order_arrived_0;

    return Container(
        decoration: BoxDecoration(
          color: COLOR.hexColor('#1c182d'),
          borderRadius: BorderRadius.circular(8.w),
        ),
        child: Padding(
          padding: EdgeInsets.all(10.w),
          child: Column(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              ProductDetilViewPage(id: orderInfo.productId!)));
                },
                child: Row(
                  // crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.all(Radius.circular(4)),
                      child: SizedBox(
                        width: 70.w,
                        height: 70.w,
                        child: ImageView(src: orderInfo.coverImg ?? ''),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(orderInfo.productTitle ?? '',
                              // '为保障你的权益，请收到商品确认无误再确认收货为保障你的权益，请收到商品确认无误再确认收货为保障你的权益，请收到商品确认无误再确认收货',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                  fontSize: 13.sp,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500)),
                          SizedBox(height: 10.w),
                          RichText(
                              text: TextSpan(children: [
                            TextSpan(
                                text: '单价',
                                style: TextStyle(
                                    fontSize: 10.sp,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500)),
                            const WidgetSpan(
                                child: SizedBox(
                              width: 4,
                            )),
                            TextSpan(
                                text: '金币',
                                style: TextStyle(
                                  fontSize: 10.sp,
                                  color: COLOR.hexColor('#eb29c6'),
                                )),
                            TextSpan(
                                text: '${orderInfo.price ?? ''}',
                                style: TextStyle(
                                    fontSize: 13.sp,
                                    color: COLOR.hexColor('#eb29c6'),
                                    fontWeight: FontWeight.w500)),
                            const WidgetSpan(
                                child: SizedBox(
                              width: 4,
                            )),
                            TextSpan(
                                text: 'x${orderInfo.goodsNum ?? ''}',
                                style: TextStyle(
                                    fontSize: 13.sp,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500)),
                          ])),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 10.w),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  RichText(
                    text: TextSpan(children: [
                      TextSpan(
                          text: '实付款',
                          style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.w500)),
                      const WidgetSpan(
                          child: SizedBox(
                        width: 4,
                      )),
                      TextSpan(
                          text: '金币',
                          style: TextStyle(
                            fontSize: 10.sp,
                            color: COLOR.hexColor('#eb29c6'),
                          )),
                      TextSpan(
                          text:
                              '${(orderInfo.price ?? 0) * (orderInfo.goodsNum ?? 0)}',
                          style: TextStyle(
                            fontSize: 15.sp,
                            color: COLOR.hexColor('#eb29c6'),
                            fontWeight: FontWeight.w500,
                          )),
                    ]),
                  ),
                  GestureDetector(
                    onTap: () {
                      if (orderInfo.isArrived == true) return;
                      _confirm(ref);
                    },
                    child: Image.asset(
                      orderArrivedAssets,
                      width: 62.w,
                    ),
                  ),
                ],
              )
            ],
          ),
        ));
  }
}
