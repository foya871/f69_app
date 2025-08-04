import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/easy_button.dart';
import '../../../../components/safe_state.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../http/api/api.dart';
import '../../../../model/play/video_detail_model.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/utils.dart';
import 'popup/short_comment_bottom_sheet.dart';

///
/// 右边操作 右侧广告, 关注, 收藏，评论，分享, 选线
///
class ShortVPOperationArea extends StatefulWidget {
  final VideoDetail detail;
  // final ValueCallback<CdnRsp>? onTapLine;
  final bool clearMode;
  final VoidCallback? onTapClearMode;

  const ShortVPOperationArea(
    this.detail, {
    super.key,
    // this.onTapLine,
    required this.clearMode,
    this.onTapClearMode,
  });

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<ShortVPOperationArea> {
  VideoDetail get detail => widget.detail;

  Widget _buildBtn({
    required String name,
    required String icon,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        EasyButton.child(
          Image.asset(
            icon,
            fit: BoxFit.fitWidth,
          ),
          width: 30.w,
          height: 30.w,
          loadingSize: 10.w,
          noSplash: true,
          onTap: onTap,
        ),
        if (name.isNotEmpty) ...[
          SizedBox(height: 2.w),
          Text(
            name,
            maxLines: 1,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 12.w),
          )
        ]
      ],
    );
  }

  Future<void> _onTapLike() async {
    final ok = await Api.toggleVideoLike(detail.videoId!, like: detail.like);
    if (ok) {
      setState(() {
        detail.onToggleLikeSuccess();
      });
    }
  }

  Widget _buildLike() => _buildBtn(
        name: detail.fakeLikes == 0
            ? '点赞'
            : Utils.numFmt(detail.fakeLikes ?? 0, upper: true),
        icon: detail.like == true
            ? AppImagePath.short_like_y
            : AppImagePath.short_like,
        onTap: _onTapLike,
      );

  Future<void> _onTapFav() async {
    final ok = await Api.toggleVideoFavorite(
      detail.videoId!,
      favorite: detail.favorite,
    );
    if (ok) {
      setState(() {
        detail.onToggleFavSuccess();
      });
    }
  }

  Widget _buildFav() => _buildBtn(
        name: detail.fakeFavorites == 0
            ? '收藏'
            : Utils.numFmt(detail.fakeFavorites ?? 0, upper: true),
        icon: detail.favorite == true
            ? AppImagePath.short_fav_y
            : AppImagePath.short_fav,
        onTap: _onTapFav,
      );

  Widget _buildComment() => _buildBtn(
        name: detail.commentNum == 0
            ? '评论'
            : Utils.numFmt(detail.commentNum ?? 0, upper: true),
        icon: AppImagePath.short_comment,
        onTap: ShortCommentBottomSheet(detail.videoId ?? 0).show,
      );

  Widget _buildShare() => _buildBtn(
        name: '分享',
        icon: AppImagePath.short_share,
        onTap: () => Get.toNamed(Routes.share),
      );

  Widget _buildClearScreen() => _buildBtn(
        name: '',
        icon: widget.clearMode
            ? AppImagePath.short_clear_screen_y
            : AppImagePath.short_clear_screen,
        onTap: () => widget.onTapClearMode?.call(),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 15.w,
      children: [
        if (!widget.clearMode) _buildLike(),
        if (!widget.clearMode) _buildFav(),
        if (!widget.clearMode) _buildComment(),
        if (!widget.clearMode) _buildShare(),
        _buildClearScreen(),
      ],
    );
  }
}
