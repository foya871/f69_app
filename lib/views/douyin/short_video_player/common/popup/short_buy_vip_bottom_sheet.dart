import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../assets/styles.dart';
import '../../../../../components/easy_button.dart';
import '../../../../../components/popup/bottomsheet/abstract_bottom_sheet.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../routes/routes.dart';
import '../../../../../utils/color.dart';
import '../../../../../utils/extension.dart';

class ShortBuyVipBottomSheet extends AbstractBottomSheet {
  ShortBuyVipBottomSheet() : super(backgroundColor: COLOR.color_13141F);
  @override
  Widget build() => _Widget();
}

class _Widget extends StatelessWidget {
  Widget _buildHeader() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          22.horizontalSpace,
          Text(
            '温馨提示',
            style: TextStyle(
              fontSize: 17.w,
              fontWeight: FontWeight.w500,
            ),
          ),
          Image.asset(
            AppImagePath.short_close_popup,
            width: 22.w,
            height: 22.w,
          ).onTap(Get.back)
        ],
      );

  Widget _buildDesc() => Text(
        '本视频为VIP视频',
        style: TextStyle(
          color: COLOR.primaryText.withValues(alpha: 0.6),
          fontSize: 16.w,
        ),
      );
  Widget _buildDesc2() => Text(
        '开通会员即可观看完整版',
        style: TextStyle(
          color: COLOR.primaryText.withValues(alpha: 0.6),
          fontSize: 16.w,
        ),
      );

  Widget _buildBtn() => EasyButton(
        '开通会员',
        width: double.infinity,
        height: 40.w,
        backgroundColor: COLOR.themeSelectedColor,
        borderRadius: Styles.borderRadius.all(21.w),
        textStyle: TextStyle(
          color: COLOR.primaryText,
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
        ),
        onTap: Get.toVip,
      );

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: Styles.borderRadius.top(12.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            20.verticalSpaceFromWidth,
            _buildHeader(),
            44.verticalSpaceFromWidth,
            _buildDesc(),
            8.verticalSpaceFromWidth,
            _buildDesc2(),
            65.verticalSpaceFromWidth,
            _buildBtn(),
            SizedBox(height: ScreenUtil().bottomBarHeight + 20.w),
          ],
        ).baseMarginHorizontal,
      );
}
