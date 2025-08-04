import 'package:f69_app/generate/app_image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../assets/styles.dart';
import '../../http/api/api.dart';
import '../../model/video_base_model.dart';
import '../../routes/routes.dart';
import '../../utils/extension.dart';
import '../../utils/utils.dart';
import '../ImageView.dart';
import '../circle_image.dart';
import '../easy_button.dart';
import '../get_builder.dart';
import 'video_duration_cell.dart';
import 'video_type_banner.dart';

class _Controller extends GetxController {
  final VideoBaseModel video;
  final VoidCallback? tap;

  _Controller({required this.video, this.tap});

  void _onTapVideo() {
    if (tap != null) {
      tap!();
    } else {
      Get.toPlayVideo(videoId: video.videoId!);
    }
  }

  void onTapDownload() {}

  void onTapLike() async {
    if (video.like == true) {
      final ok = await Api.cancelVideoLike(video.videoId!);
      if (ok) {
        video.like = false;
        video.fakeLikes = video.fakeLikes! - 1;
        update();
      }
    } else {
      final ok = await Api.likeVideo(video.videoId!);
      if (ok) {
        video.like = true;
        video.fakeLikes = video.fakeLikes! + 1;
        update();
      }
    }
  }

  void onTapFavorite() async {
    if (video.favorite == true) {
      final ok = await Api.cancelVideoFavorite(video.videoId!);
      if (ok) {
        video.favorite = false;
        video.fakeFavorites = video.fakeFavorites! - 1;
        update();
      }
    } else {
      final ok = await Api.favoriteVideo(video.videoId!);
      if (ok) {
        video.favorite = true;
        video.fakeFavorites = video.fakeFavorites! + 1;
        update();
      }
    }
  }

  void onTapAttention() async {
    if (video.attention == true) {
      final ok = await Api.cancelAttentionUser(video.userId!);
      if (ok) {
        video.attention = false;
        update();
      }
    } else {
      final ok = await Api.attentionUser(video.userId!);
      if (ok) {
        video.attention = true;
        update();
      }
    }
  }
}

class VideoBaseCell extends StatelessWidget {
  static final smallWidth = 167.w;
  static final smallImageHeight = 96.w;

  static const bigWidth = double.infinity;
  static final bigImageHeight = 180.w;

  static const userBigWidth = double.infinity;
  static final userBigImageHeight = 180.w;

  static final bigVerticalWidth = 163.w;
  static final bigVerticalImageHeight = 210.w;

  final VideoBaseModel _video;
  final double? titleFontSize;
  final EdgeInsets? titlePadding;
  final BorderRadius? borderRadius;
  final double imageHeight;
  final double? width;
  final bool showVideoTypeBanner; // 是否显示右上支付方式
  final bool showVideoTypeBannerFree; // 是否显示免费 必现showVideoTypeBanner为true
  final VoidCallback? tap;
  // operationRow
  final bool showPlay; // 是否显示播放icon
  final bool showLike; // 是否显示点赞
  final bool showDownload; //  是否显示下载
  final bool showFavorite; // 是否显示收藏
  final double? playIconSize; // 播放icon宽高
  final double? operationIconSize; // 点赞，下载，收藏icon宽高
  final EdgeInsets? operationPadding; // 操作行的padding
  final double? operationSpacing; // 下载和收藏的距离
  // user
  final bool showUser; // 显示用户行
  final double? userPortraitSize; // 头像大小

  const VideoBaseCell({
    super.key,
    required VideoBaseModel video,
    this.titleFontSize,
    this.titlePadding,
    this.borderRadius,
    required this.imageHeight,
    this.width,
    this.showVideoTypeBanner = true,
    this.showVideoTypeBannerFree = false,
    this.tap,
    this.showPlay = false,
    this.showLike = false,
    this.showDownload = false,
    this.showFavorite = false,
    this.playIconSize,
    this.operationIconSize,
    this.operationPadding,
    this.operationSpacing,
    this.showUser = false,
    this.userPortraitSize,
  }) : _video = video;

  //一行两个，图片高度96，宽度167
  VideoBaseCell.small({
    super.key,
    required VideoBaseModel video,
    this.showVideoTypeBanner = true,
    this.showVideoTypeBannerFree = false,
    this.tap,
  })  : _video = video,
        titleFontSize = Styles.fontSize.s,
        titlePadding = EdgeInsets.symmetric(horizontal: 4.w),
        borderRadius = Styles.borderRaidus.m,
        imageHeight = smallImageHeight,
        width = smallWidth,
        showPlay = false,
        showLike = false,
        showDownload = false,
        showFavorite = false,
        playIconSize = 20.w,
        operationIconSize = 11.w,
        operationPadding = EdgeInsets.symmetric(horizontal: 2.w),
        operationSpacing = 15.w,
        showUser = false,
        userPortraitSize = null;

  // 一行三个，图片高度142， 宽度110
  VideoBaseCell.smallVertical({
    super.key,
    required VideoBaseModel video,
    this.showVideoTypeBanner = true,
    this.showVideoTypeBannerFree = false,
    this.tap,
  })  : _video = video,
        titleFontSize = Styles.fontSize.s,
        titlePadding = EdgeInsets.zero,
        borderRadius = Styles.borderRaidus.m,
        imageHeight = 142.w,
        width = 110.w,
        showPlay = false,
        showLike = false,
        showDownload = false,
        showFavorite = false,
        playIconSize = 20.w,
        operationIconSize = 11.w,
        operationPadding = EdgeInsets.symmetric(horizontal: 2.w),
        operationSpacing = 15.w,
        showUser = false,
        userPortraitSize = null;

  // 一行两个 竖版
  VideoBaseCell.bigVertical({
    super.key,
    required VideoBaseModel video,
    this.showVideoTypeBanner = true,
    this.showVideoTypeBannerFree = false,
    this.tap,
  })  : _video = video,
        titleFontSize = Styles.fontSize.s,
        titlePadding = EdgeInsets.zero,
        borderRadius = Styles.borderRaidus.m,
        imageHeight = bigVerticalImageHeight,
        width = bigVerticalWidth,
        showPlay = false,
        showLike = false,
        showDownload = false,
        showFavorite = false,
        playIconSize = 40.w,
        operationIconSize = 22.w,
        operationPadding = EdgeInsets.symmetric(horizontal: 10.w),
        operationSpacing = 30.w,
        showUser = false,
        userPortraitSize = null;

  // 图片高度180 圆角，不显示操作行
  VideoBaseCell.big({
    super.key,
    required VideoBaseModel video,
    this.showVideoTypeBanner = true,
    this.showVideoTypeBannerFree = false,
    this.tap,
  })  : _video = video,
        titleFontSize = Styles.fontSize.s,
        titlePadding = EdgeInsets.zero,
        borderRadius = Styles.borderRaidus.m,
        imageHeight = bigImageHeight,
        width = bigWidth,
        showPlay = false,
        showLike = false,
        showDownload = false,
        showFavorite = false,
        playIconSize = 40.w,
        operationIconSize = 22.w,
        operationPadding = EdgeInsets.symmetric(horizontal: 10.w),
        operationSpacing = 30.w,
        showUser = false,
        userPortraitSize = null;

  VideoBaseCell.userBig({
    super.key,
    required VideoBaseModel video,
    this.showVideoTypeBanner = true,
    this.showVideoTypeBannerFree = false,
    this.tap,
  })  : _video = video,
        titleFontSize = Styles.fontSize.s,
        titlePadding = EdgeInsets.zero,
        borderRadius = Styles.borderRaidus.m,
        imageHeight = userBigImageHeight,
        width = userBigWidth,
        showPlay = false,
        showLike = false,
        showDownload = false,
        showFavorite = false,
        playIconSize = 40.w,
        operationIconSize = 22.w,
        operationPadding = EdgeInsets.symmetric(horizontal: 10.w),
        operationSpacing = 30.w,
        showUser = true,
        userPortraitSize = 34.w;

  //图片高度192 图片无圆角, 显示播放按钮和操作行
  VideoBaseCell.bigSw({
    super.key,
    required VideoBaseModel video,
    this.showVideoTypeBanner = true,
    this.showDownload = false,
    this.showVideoTypeBannerFree = false,
    this.tap,
  })  : _video = video,
        titleFontSize = Styles.fontSize.s,
        titlePadding = EdgeInsets.symmetric(horizontal: 10.w),
        borderRadius = BorderRadius.zero,
        imageHeight = 192.w,
        width = 1.sw,
        showPlay = true,
        showLike = true,
        showFavorite = true,
        playIconSize = 40.w,
        operationIconSize = 22.w,
        operationPadding = EdgeInsets.symmetric(horizontal: 10.w),
        operationSpacing = 30.w,
        showUser = false,
        userPortraitSize = null;

  Widget _buildVideoType(_Controller _) => VideoTypeBanner(
        videoType: _.video.videoType!,
        price: _.video.price,
        showFree: showVideoTypeBannerFree,
      );

  Widget _buildDuration(_Controller _) =>
      VideoDurationCell(playTime: _.video.playTime);

  Widget _buildCover(_Controller _) => ImageView(
        src: _.video.cover,
        width: double.infinity,
        height: imageHeight,
        fit: BoxFit.cover,
        borderRadius: borderRadius ?? Styles.borderRadius.m,
      );

  Widget _buildPlayIcon() {
    final size = playIconSize ?? 40.w;
    return Image.asset(AppImagePath.images_icons_play_white, width: size, height: size);
  }

  Widget? _buildOperation(_Controller _) {
    if (!showLike && !showDownload && !showFavorite) {
      return null;
    }
    final iconSize = operationIconSize ?? 22.w;
    final textStyle = TextStyle(color: Styles.color.greyWhiteText);

    Widget like = const SizedBox.shrink();
    if (showLike) {
      final icon = (_.video.like ?? false)
          ? Image.asset(AppImagePath.images_icons_like_y, width: iconSize, height: iconSize)
          : Image.asset(AppImagePath.images_icons_like, width: iconSize, height: iconSize);
      final text = Utils.numFmt(_.video.fakeLikes!, upper: true);
      like = Row(children: [
        Container(color: Colors.transparent, child: icon),
        Text(text, style: textStyle)
      ]).onTap(_.onTapLike);
    }
    Widget download = const SizedBox.shrink();
    if (showDownload) {
      final icon = Image.asset(
        AppImagePath.images_icons_download,
        width: iconSize,
        height: iconSize,
      );
      download = Row(children: [icon, Text('下载', style: textStyle)])
          .onTap(_.onTapDownload);
    }
    Widget favorite = const SizedBox.shrink();
    if (showFavorite) {
      final icon = _.video.favorite ?? false
          ? Image.asset(AppImagePath.images_icons_fav_y, width: iconSize, height: iconSize)
          : Image.asset(AppImagePath.images_icons_fav, width: iconSize, height: iconSize);
      favorite = Row(children: [icon, Text('收藏', style: textStyle)])
          .onTap(_.onTapFavorite);
    }

    return Padding(
      padding: operationPadding ?? EdgeInsets.zero,
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        like,
        Row(
          children: [
            download,
            SizedBox(width: operationSpacing),
            favorite,
          ],
        )
      ]),
    );
  }

  Widget _buildTitle(_Controller _) {
    return Padding(
      padding: titlePadding ?? EdgeInsets.symmetric(vertical: 8.w),
      child: Text(
        _.video.title ?? '',
        maxLines: 1,
        style: TextStyle(
          color: Styles.color.whiteText,
          fontSize: Styles.fontSize.sm,
          overflow: TextOverflow.ellipsis,
        ).copyWith(fontSize: titleFontSize),
      ),
    );
  }

  Widget _buildUser(_Controller _) {
    final attention = _.video.attention == true;
    final btnText = attention ? '已关注' : '关注';
    final btnBorderColor = attention ? Styles.color.greyWhiteText : null;
    final btnBgColor = attention ? null : Styles.color.primaryPink;
    final btnBorderRadius = Styles.borderRadius.xxl;
    final btnTextStyle = attention
        ? TextStyle(
            color: Styles.color.greyWhiteText,
            fontSize: Styles.fontSize.s,
            fontWeight: FontWeight.bold,
          )
        : TextStyle(
            color: Styles.color.whiteText,
            fontSize: Styles.fontSize.s,
            fontWeight: FontWeight.bold,
          );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CircleImage(url: _.video.logo, size: 34.w, fit: BoxFit.contain),
            SizedBox(width: 6.w),
            Text(_.video.nickName ?? '')
          ],
        ),
        EasyButton(
          btnText,
          width: 52.w,
          height: 24.w,
          borderColor: btnBorderColor,
          borderRadius: btnBorderRadius,
          backgroundColor: btnBgColor,
          textStyle: btnTextStyle,
          onTap: _.onTapAttention,
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return LocalGetBuilder<_Controller>(
      key: UniqueKey(),
      init: _Controller(video: _video, tap: tap),
      builder: (_) {
        final List<Widget> stack = [];
        stack.add(_buildCover(_));
        if (showVideoTypeBanner) {
          stack
              .add(Positioned(top: 6.w, right: 6.w, child: _buildVideoType(_)));
        }
        stack.add(_buildDuration(_));
        if (showPlay) {
          stack.add(Positioned.fill(child: Center(child: _buildPlayIcon())));
        }
        final operaion = _buildOperation(_);
        return SizedBox(
          width: width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(children: stack).onTap(_._onTapVideo),
              SizedBox(height: 6.w),
              _buildTitle(_),
              if (operaion != null) ...[SizedBox(height: 12.w), operaion],
              if (showUser) ...[SizedBox(height: 6.w), _buildUser(_)],
            ],
          ),
        );
      },
    );
  }
}
