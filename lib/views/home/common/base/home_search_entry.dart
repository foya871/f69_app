import 'package:f69_app/generate/app_image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/extension.dart';

class HomeSearchEntry extends StatelessWidget {
  const HomeSearchEntry({super.key});

  Widget _buildFakeInput() {
    return Container(
      height: 32.w,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.1),
        borderRadius: Styles.borderRadius.xl,
      ),
      child: Row(
        children: [
          SizedBox(width: 10.w),
          Image.asset(AppImagePath.images_icons_search,
              width: 22.w, height: 22.w),
          SizedBox(width: 5.w),
          Text(
            '输入搜索内容',
            style: TextStyle(
              color: Colors.white.withOpacity(0.5),
              fontSize: 13.w,
            ),
          )
        ],
      ),
    ).onTap(() => Get.toNamed(Routes.search));
  }

  // Widget _buildCheckInIcon() => Image.asset(
  //       AppImagePath.images_icons_ic_check_in_entry,
  //       width: 34.w,
  //       height: 34.w,
  //     ).onTap(() => Get.toNamed(Routes.siginin));

  Widget _buildAiEntryIcon() => Image.asset(
        AppImagePath.images_icons_ic_ai_entry,
        width: 34.w,
        height: 34.w,
      ).onTap(Get.toAiHome);

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 11.w,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: _buildFakeInput()),
        _buildAiEntryIcon(),
        // _buildCheckInIcon(),
      ],
    );
  }
}
