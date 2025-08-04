/*
 * @Author: wangdazhuang
 * @Date: 2024-09-21 14:50:51
 * @LastEditTime: 2024-09-21 17:56:05
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/components/short_widget/theme_horizontal_cell.dart
 */
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../assets/styles.dart';
import '../../model/theme/theme_models.dart';
import '../ImageView.dart';

class ThemeHorizontalCell extends StatelessWidget {
  final ThemeModel model;
  final VideoMarkType videoMark;
  final double? width;
  final double? height;

  const ThemeHorizontalCell({
    super.key,
    required this.model,
    required this.videoMark,
    this.width,
    this.height,
  });

  Widget _buildImage() => ImageView(
        src: model.coverImg,
        borderRadius: Styles.borderRadius.m,
        width: double.infinity,
        height: double.infinity,
      );

  Widget _buildMaskAndName() => Container(
        color: Styles.color.lightBlackMask,
        alignment: Alignment.center,
        child: Center(
          child: Text(
            model.themeName,
            maxLines: 1,
            overflow: TextOverflow.clip,
            style: TextStyle(
              color: Styles.color.whiteText,
              fontSize: Styles.fontSize.sm,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
          Container(
            width: width ?? 80.w,
            height: 40.w,
            decoration: BoxDecoration(borderRadius: Styles.borderRaidus.m),
            clipBehavior: Clip.hardEdge,
            child: _buildImage(),
          ),
          SizedBox(
            height: 4.w,
          ),
          Text(
            model.themeName,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.clip,
            style: kTextStyle(
              Colors.white,
              fontsize: 13,
            ),
          )
        ])
        .paddingOnly(bottom: 12.w)
        .onTap(() => Get.toTheme(model.themeId, videoMark: videoMark));
  }
}
