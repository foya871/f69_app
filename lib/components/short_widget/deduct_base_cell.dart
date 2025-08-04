import 'package:f69_app/generate/app_image_path.dart';

import '../../assets/styles.dart';
import '../marqueer/marqueer_list.dart';
import '../../model/deduct/deduct_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeductBaseCell extends StatelessWidget {
  final List<DeductTypeModel> deducts;

  const DeductBaseCell({super.key, required this.deducts});

  @override
  Widget build(BuildContext context) {
    if (deducts.isEmpty) {
      return const SizedBox.shrink();
    }
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        height: 30.w,
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        decoration: BoxDecoration(
          color: Styles.color.lightBgColor,
          borderRadius: Styles.borderRaidus.m,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(AppImagePath.images_icons_notice, width: 16.w, height: 16.w),
            SizedBox(width: 10.w),
            Expanded(child: MarqueerList.deducts(deducts)),
          ],
        ),
      ),
    );
  }
}
