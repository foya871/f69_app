import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../assets/styles.dart';
import '../../model/jhs/jhs_models.dart';
import '../ImageView.dart';

// 聚划算 在详情页
class JhsCollectionSmallCell extends StatelessWidget {
  final JhsCollectionModel info;
  final double? height; // 控件高度，也是图片宽度

  const JhsCollectionSmallCell({super.key, required this.info, this.height});

  Widget _buildCover(double h) {
    return ImageView(
      src: info.collectionCoverImg,
      width: h,
      height: h,
      borderRadius: Styles.borderRaidus.m,
    );
  }

  Widget _buildInfo() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            info.collectionName,
            maxLines: 2,
            style: TextStyle(
              fontSize: Styles.fontSize.sm,
              color: Styles.color.whiteText,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            '已出售：${info.incomeCount}次',
            style: TextStyle(
              fontSize: Styles.fontSize.s,
              color: Styles.color.greyWhiteText,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          // 内含xx部视频
          // 宽度自适应
          Row(
            children: [
              Container(
                height: 26.w,
                decoration: BoxDecoration(
                  color: Styles.color.whiteTextBg,
                  borderRadius: Styles.borderRaidus.xl,
                ),
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: EasyRichText(
                      '内含${info.videoNum}部视频',
                      defaultStyle: TextStyle(
                          fontSize: Styles.fontSize.s,
                          color: Styles.color.whiteText),
                      patternList: [
                        EasyRichTextPattern(
                          targetString: '${info.videoNum}',
                          style: TextStyle(color: Styles.color.primaryPink),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final h = height ?? 100.w;
    return SizedBox(
      height: h,
      child: Row(
        children: [
          _buildCover(h),
          Expanded(child: _buildInfo()),
        ],
      ),
    );
  }
}
