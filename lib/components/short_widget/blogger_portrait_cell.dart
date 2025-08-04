import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../assets/styles.dart';
import '../../model/blogger/blogger_models.dart';
import '../../routes/routes.dart';
import '../../utils/extension.dart';
import '../circle_image.dart';

class BloggerPortraitCell extends StatelessWidget {
  final BloggerModel blogger;
  final double? width;
  final int? imageWidth;
  final TextStyle? textStyle;

  const BloggerPortraitCell({
    super.key,
    required this.blogger,
    this.textStyle,
    this.width,
    this.imageWidth,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 66.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleImage.network(blogger.logo, size: 54.w),
          Text(
            blogger.nickName,
            maxLines: 1,
            style: textStyle ??
                TextStyle(
                  overflow: TextOverflow.ellipsis,
                  fontSize: Styles.fontSize.s,
                  color: Styles.color.whiteText,
                ),
          ),
        ],
      ),
    ).onTap(() => Get.toPersoMain(userId: blogger.userId));
  }
}
