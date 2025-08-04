import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/components/common_permission_alert.dart';
import 'package:f69_app/providers/product/product_address/product_address.dart';
import 'package:f69_app/providers/product/product_detail/product_detail.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/services/user_service.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../generate/app_image_path.dart';
import 'address.dart';

class OrderConfirmView extends ConsumerStatefulWidget {
  const OrderConfirmView({super.key, required this.tag});

  final String tag;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OrderConfirmViewState();
}

class _OrderConfirmViewState extends ConsumerState<OrderConfirmView> {
  final String _addressEditDialogTag = 'address_edit_dialog';

  int _goodsNum = 1;

  void _decrement() {
    if (_goodsNum > 1) {
      setState(() {
        _goodsNum--;
      });
    }
  }

  void _increment() {
    setState(() {
      _goodsNum++;
    });
  }

  Widget _buildClose() {
    return Positioned(
      top: 32.w,
      right: 15.w,
      child: GestureDetector(
        onTap: () {
          // Navigator.pop(context);
          SmartDialog.dismiss(tag: widget.tag);
        },
        child: Image.asset(
          AppImagePath.images_icons_close,
          width: 16.w,
          height: 16.w,
        ),
      ),
    );
  }

  Widget _buildProductInfo() {
    final productDetail = ref.watch(productDetailViewModelProvider);
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.all(
            Radius.circular(4),
          ),
          child: SizedBox(
            width: 70.w,
            height: 70.w,
            child: ImageView(src: productDetail.coverImg ?? ''),
          ),
        ),
        SizedBox(
          width: 10.w,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.ideographic,
          children: [
            Text(
              '金币',
              style: TextStyle(
                fontSize: 12.sp,
                color: COLOR.hexColor('#eb29c6'),
              ),
            ),
            Text(
              '${productDetail.price}',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w500,
                color: COLOR.hexColor('#eb29c6'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCountAction() {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            _decrement();
          },
          child: Image.asset(
            AppImagePath.images_icons_ic_minus,
            width: 20.w,
            height: 20.w,
          ),
        ),
        SizedBox(
          width: 80.w,
          child: Center(
            child: Text(
              '$_goodsNum',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
                color: COLOR.hexColor('#333333'),
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: _increment,
          child: Image.asset(
            AppImagePath.images_icons_ic_plus,
            width: 20.w,
            height: 20.w,
          ),
        ),
      ],
    );
  }

  Widget _buildCount() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '数量',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: COLOR.hexColor('#333333'),
          ),
        ),
        ClipRRect(
          borderRadius: const BorderRadius.all(
            Radius.circular(40),
          ),
          child: Container(
            decoration: BoxDecoration(
              color: COLOR.hexColor('#eeeeee'),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.w),
              child: _buildCountAction(),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildAddressView() {
    final address = ref.watch(productAddressViewModelProvider);
    final addressNotifier = ref.read(productAddressViewModelProvider.notifier);

    String addressViewText = addressNotifier.isOk()
        ? '${address['contactDetails']} ${address['detailAddress']} ${address['address']}'
        : '添加收获地址';

    return Row(
      children: [
        SizedBox(
          width: 10.w,
        ),
        Expanded(
          child: Text(
            addressViewText,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: COLOR.hexColor('#333333'),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        SizedBox(
          width: 10.w,
        ),
        Image.asset(
          AppImagePath.images_icons_ic_arrow_right,
          width: 7.2.w,
          height: 13.w,
        ),
        SizedBox(
          width: 15.w,
        ),
      ],
    );
  }

  Widget _buildEditAddressDialog() {
    return AddressEdit(tag: _addressEditDialogTag);
  }

  Widget _buildAddress() {
    return AspectRatio(
      aspectRatio: 332 / 45,
      child: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImagePath.images_bg_address),
          ),
        ),
        child: GestureDetector(
          onTap: () {
            // 选择地址
            SmartDialog.show(
              tag: _addressEditDialogTag,
              builder: (_) => _buildEditAddressDialog(),
              alignment: Alignment.centerRight,
            );
          },
          child: _buildAddressView(),
        ),
      ),
    );
  }

  void _buy() async {
    if (!ref.read(productAddressViewModelProvider.notifier).isOk()) {
      SmartDialog.showToast('请先添加收货地址', alignment: Alignment.center);
      return;
    }

    final productDetail = ref.read(productDetailViewModelProvider);
    final gold = Get.find<UserService>().assets.gold ?? 0;
    final totalPrice = _goodsNum * (productDetail.price ?? 0);

    if (gold < totalPrice) {
      permission_alert(Get.context!, desc: "余额不足,请前往充值", oktitle: "去充值",
          okAction: () {
        Get.toWallet();
      });
      return;
    }

    try {
      SmartDialog.showLoading(msg: '购买中...');
      await ref.read(productDetailViewModelProvider.notifier).buy(_goodsNum);
      SmartDialog.dismiss();
      SmartDialog.showToast('购买成功');
      SmartDialog.dismiss(tag: widget.tag);
    } catch (e) {
      SmartDialog.showToast('购买失败');
    }
  }

  Widget _buildBuyButton() {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              _buy();
            },
            child: Container(
              decoration: BoxDecoration(
                color: COLOR.hexColor('#eb29c6'),
                borderRadius: BorderRadius.all(
                  Radius.circular(24.w),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Center(
                  child: Text(
                    '立即购买',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: COLOR.hexColor('#ffffff'),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 320.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.w),
              topRight: Radius.circular(20.w),
            ),
          ),
          padding: EdgeInsets.only(bottom: kIsWeb ? 34.w : 0),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 32.w, horizontal: 15.w),
            child: Column(
              children: [
                _buildProductInfo(),
                SizedBox(
                  height: 30.w,
                ),
                _buildCount(),
                SizedBox(
                  height: 20.w,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '添加收货地址',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: COLOR.hexColor('#333333'),
                    ),
                  ),
                ),
                SizedBox(
                  height: 10.w,
                ),
                _buildAddress(),
                Expanded(child: Container()),
                _buildBuyButton(),
              ],
            ),
          ),
        ),
        _buildClose(),
      ],
    );
  }
}
