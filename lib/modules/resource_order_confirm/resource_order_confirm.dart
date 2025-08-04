import 'package:f69_app/components/common_permission_alert.dart';
import 'package:f69_app/providers/resource/detail/detail.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/services/user_service.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../generate/app_image_path.dart';

class ResourceOrderConfirmView extends ConsumerStatefulWidget {
  const ResourceOrderConfirmView({super.key, required this.tag});

  final String tag;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ResourceOrderConfirmViewState();
}

class _ResourceOrderConfirmViewState
    extends ConsumerState<ResourceOrderConfirmView> {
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
          AppImagePath.images_icons_ic_close,
          width: 16.w,
          height: 16.w,
        ),
      ),
    );
  }

  void _buy() async {
    final model = ref.read(resourceDetailViewModelProvider);
    final gold = Get.find<UserService>().assets.gold ?? 0;

    if (gold <= (model.price ?? 0)) {
      permission_alert(Get.context!, desc: "余额不足,请前往充值", oktitle: "去充值",
          okAction: () {
        Get.toWallet();
      });
      return;
    }

    try {
      SmartDialog.showLoading(msg: '购买中...');
      await ref
          .read(resourceDetailViewModelProvider.notifier)
          .buy(model.resourceId!);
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
                    '确认支付',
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
    final model = ref.watch(resourceDetailViewModelProvider);
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 260.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.w),
              topRight: Radius.circular(20.w),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 32.w, horizontal: 15.w),
            child: Column(
              children: [
                Text(
                  '确认支付',
                  style: TextStyle(
                      fontSize: 16.sp,
                      color: COLOR.hexColor('#333333'),
                      fontWeight: FontWeight.w500),
                ),
                SizedBox(
                  height: 20.w,
                ),
                Text(
                  '支持分享，支持作者',
                  style: TextStyle(
                      fontSize: 15.sp,
                      color: COLOR.hexColor('#333333'),
                      fontWeight: FontWeight.w500),
                ),
                SizedBox(
                  height: 10.w,
                ),
                Text(
                  '您的付费是作者分享更好内容的动力',
                  style: TextStyle(
                      fontSize: 13.sp,
                      color: COLOR.hexColor('#828282'),
                      fontWeight: FontWeight.w500),
                ),
                SizedBox(
                  height: 20.w,
                ),
                Text(
                  '${model.price}金币',
                  style: TextStyle(
                      fontSize: 24.sp,
                      color: COLOR.hexColor('#000000'),
                      fontWeight: FontWeight.w500),
                ),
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
