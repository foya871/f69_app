import 'package:f69_app/assets/styles.dart';
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/model/comment/comment_model.dart';
import 'package:f69_app/utils/ad_jump.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/utils/utils.dart';
import 'package:f69_app/views/player/views/comment_sub_cell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../http/service/api_service.dart';

class CommentCell extends StatefulWidget {
  final CommentModel model;
  final void Function(CommentModel) tap;
  final void Function(CommentModel, CommentModel) tapList;
  const CommentCell({
    super.key,
    required this.model,
    required this.tap,
    required this.tapList,
  });

  @override
  State<StatefulWidget> createState() {
    return CommentCellState();
  }
}

class CommentCellState extends State<CommentCell> {
  CommentModel get model => widget.model;

  String get logo => model.isAd ? model.ad?.adImage ?? '' : model.logo;
  String get name => model.isAd ? model.ad?.adName ?? '' : model.nickName;
  String get content => model.isAd ? model.ad?.desc ?? '' : model.content;
  String get time => model.isAd
      ? Utils.dateAgo(model.ad?.createdAt ?? '')
      : Utils.dateAgo(model.createdAt);

  Widget _buildLogo() => ImageView(
        height: 36.w,
        width: 36.w,
        src: logo,
        borderRadius: BorderRadius.circular(18.w),
      );

  /// 刷新
  Future getSecondCommentList() async {
    try {
      final s = await httpInstance.get(
        url: "video/commentList",
        queryMap: {
          "page": 1,
          "pageSize": 50,
          "videoId": int.tryParse(Get.parameters['id'] ?? '') ?? 0,
          "parentId": widget.model.commentId,
        },
        complete: CommentModel.fromJson,
      );
      if (s is List<CommentModel> == false) {
        return;
      }
      widget.model.replyItems = s;
      if (mounted) {
        setState(() {});
      }
    } catch (_) {}
  }

  Widget _buildReplyBox() {
    if (model.replyNum == 0) return const SizedBox.shrink();
    if (model.replyItems?.isEmpty == true) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(AppImagePath.player_line, width: 24.w, height: 1.w),
          2.horizontalSpace,
          Text(
            "展开${widget.model.replyNum}条回复",
            style: kTextStyle(COLOR.hexColor("#999"), fontsize: 13),
          ),
          2.horizontalSpace,
          Image.asset(AppImagePath.search_ic_tag_zk, width: 12.w, height: 12.w),
        ],
      ).marginTop(5.w).onTap(() => getSecondCommentList());
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widget.model.replyItems!
          .map(
            (e) => CommentSubCell(
              model: e,
              tap: (subItem) {
                widget.tapList(widget.model, subItem);
              },
            ),
          )
          .toList(),
    ).marginTop(6.w);
  }

  bool get isCommon => !model.isAd && model.officialComment == false;
  Color get txtColor => isCommon ? Colors.white : COLOR.themeSelectedColor;

  Widget _buildRight() {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(left: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name,
                style: kTextStyle(txtColor,
                    fontsize: 15.w, weight: FontWeight.w500)),
            5.verticalSpace,
            Text(content, style: kTextStyle(txtColor, fontsize: 14.w)),
            5.verticalSpace,
            Text(
              "$time ${model.isAd ? '' : '回复'}",
              style: kTextStyle(COLOR.hexColor("#999"), fontsize: 13.w),
            ),
            _buildReplyBox(),
          ],
        ),
      ),
    );
  }

  void _tapAction() {
    //广告
    if (model.isAd) {
      final ad = model.ad;
      if (ad != null) {
        kAdjump(ad, ad.adId ?? 0);
      }
      return;
    }
    //官方
    if (model.officialComment) {
      jumpExternalAddress(model.jumpUrl, null);
      return;
    }
    widget.tap(widget.model);
  }

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLogo(),
          _buildRight(),
        ],
      ).marginBottom(10.w).onOpaqueTap(_tapAction);
}
