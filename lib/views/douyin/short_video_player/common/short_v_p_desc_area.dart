import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../assets/styles.dart';
import '../../../../components/expandable/easy_expandable_text.dart';
import '../../../../components/safe_state.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../model/play/video_detail_model.dart';
import '../../../../model/resource/resource_video_model.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/color.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import '../../../../utils/utils.dart';
import 'ad/short_desc_top_ad.dart';
import 'popup/short_buy_vip_bottom_sheet.dart';
import 'popup/short_select_line_bottom_sheet.dart';

///
/// 左边文字区域， 标签，名称，购买信息
///
class ShortVPDescArea extends StatefulWidget {
  final VideoDetail detail;
  final VoidCallback? onTapBuy;
  final List<CdnRsp> cdnLines;
  final ValueCallback<CdnRsp>? onTapLine;
  // final VoidCallback? onTapClearMode;

  const ShortVPDescArea(
    this.detail, {
    super.key,
    this.onTapBuy,
    required this.cdnLines,
    this.onTapLine,
    // this.onTapClearMode,
  });

  @override
  State createState() => _State();
}

class _State extends SafeState<ShortVPDescArea> {
  VideoDetail get detail => widget.detail;

  Widget _buildBuyInfo() {
    if (detail.canWatch!) return const SizedBox.shrink();
    String text = '';
    VoidCallback? onTap;
    switch (detail.reasonType) {
      case 2:
        text = '${detail.price!.toStringAsShort()}金币 解锁';
        onTap = widget.onTapBuy;
        break;
      default:
        text = '开通会员观看完整版';
        onTap = () => ShortBuyVipBottomSheet().show();
        break;
    }
    return Container(
      padding: EdgeInsets.symmetric(vertical: 5.w, horizontal: 15.w),
      decoration: BoxDecoration(
        color: COLOR.themeSelectedColor,
        borderRadius: Styles.borderRadius.all(18.5.w),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 12.w),
      ),
    ).onTap(onTap);
  }

  // Widget _buildProfile() {
  //   return Text(
  //     '@${detail.nickName ?? ''}',
  //     style: TextStyle(fontSize: 14.w, fontWeight: FontWeight.w500),
  //   ).onTap(() => Get.toBloggerDetail(userId: detail.userId!));
  // }

  Widget _buildTitle() => EasyExpandableText(
        detail.title ?? '',
        maxLines: 3,
        style: TextStyle(fontSize: 13.w, color: Colors.white),
      );

  Widget _buildOneInfo(String icon, String text, {VoidCallback? onTap}) => Row(
        spacing: 2.w,
        children: [
          Image.asset(icon, width: 16.w, height: 16.w),
          Text(
            text,
            style: TextStyle(
              color: COLOR.white.withValues(alpha: 0.6),
              fontSize: 12.w,
            ),
          )
        ],
      ).onOpaqueTap(onTap);

  Widget _buildInfoRow() => Row(
        spacing: 16.w,
        children: [
          _buildOneInfo(
            AppImagePath.short_watch_num,
            Utils.numFmt(detail.fakeWatchNum ?? 0),
          ),
          _buildOneInfo(
            AppImagePath.short_duration,
            Utils.secondsToTime(detail.playTime ?? 0),
          ),
          _buildOneInfo(
            AppImagePath.short_select_line,
            '切换线路',
            onTap: () {
              ShortSelectLineBottomSheet(
                lines: widget.cdnLines,
                current: detail.cdnRes,
                onTap: widget.onTapLine,
              ).show();
            },
          ),
        ],
      );

  Widget _buildOneTag(String tag) => IntrinsicWidth(
        child: Container(
          decoration: BoxDecoration(
            color: COLOR.white.withValues(alpha: 0.2),
            borderRadius: Styles.borderRadius.all(14.w),
          ),
          padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 5.w),
          alignment: Alignment.center,
          child: Text(
            '#$tag',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: COLOR.white.withValues(alpha: 0.8),
              fontSize: 13.w,
            ),
          ),
        ).onTap(() => Get.toShortTagDetail(tag)),
      );

  Widget _buildTags() {
    final len = detail.tagTitles!.length;
    List<String> tags = detail.tagTitles!;
    const maxCount = 4;
    if (len > maxCount) {
      tags = tags.sublist(0, maxCount);
    }
    if (tags.isEmpty) return const SizedBox.shrink();

    return ClipRect(
      child: SizedBox(
        height: 32.w,
        child: Wrap(
          spacing: 8.w,
          runSpacing: 8.w,
          children: tags.map(_buildOneTag).toList(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10.w,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        ShortDescTopAd(margin: EdgeInsets.only(bottom: 10.w)),
        _buildBuyInfo(),
        // _buildProfile(),
        _buildTitle(),
        _buildInfoRow(),
        if (detail.tagTitles?.isNotEmpty == true) _buildTags(),
      ],
    );
  }
}
