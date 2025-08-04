import 'package:f69_app/assets/styles.dart';
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/components/ad_banner/icon_ad.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/player/controllers/video_play_controller.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/ad_jump.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/enum.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../utils/utils.dart';

class PlayerCommonInfoWidget extends StatelessWidget {
  final VideoPlayController vc;
  const PlayerCommonInfoWidget({super.key, required this.vc});

  _buildSmallAd() {
    return vc.smallAd.coverPicture?.isEmpty ?? true
        ? const SizedBox(
            height: 0,
          )
        : GestureDetector(
            onTap: () {
              kAdjump(
                vc.smallAd.jumpUrl!,
                vc.smallAd.publicityId!,
              );
            },
            child: Container(
              height: 50.w,
              width: 340.w,
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
              ),
              child: ImageView(
                src: vc.smallAd.coverPicture!,
                fit: BoxFit.cover,
              ),
            ),
          );
  }

  _buildTitle() {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Text(
        vc.currentVideo.title ?? '',
        maxLines: 2,
        textAlign: TextAlign.left,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  _buildTags() {
    final tags = vc.currentVideo.tagTitles ?? [];
    return tags.isEmpty
        ? const SizedBox(
            height: 0,
          )
        : Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: tags
                  .map(
                    (e) => Text(
                      '#$e',
                      textAlign: TextAlign.center,
                      style:
                          kTextStyle(COLOR.hexColor('#eb29c6'), fontsize: 14.w),
                    ).marginOnly(right: 5.w).onTap(() {
                      Get.toNamed(Routes.tagvideos, arguments: [e]);
                    }),
                  )
                  .toList(),
            ),
          );
  }

  _buildLogo() {
    return GestureDetector(
      onTap: () {
        if (vc.currentVideo.userId == 0) {
          return;
        }
        Get.toPersoMain(userId: vc.currentVideo.userId!);
      },
      child: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(17),
              clipBehavior: Clip.hardEdge,
              child: SizedBox(
                width: 34,
                height: 34,
                child: ImageView(src: vc.currentVideo.logo ?? ''),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 6),
                child: Text(
                  vc.currentVideo.nickName ?? '',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w500),
                ),
              ),
            ),
            Text(
              "${Utils.numFmt(vc.currentVideo.fakeWatchNum ?? 0)}次播放",
              style:
                  TextStyle(color: COLOR.hexColor("#a1a2a7"), fontSize: 12.sp),
            ),
            // Padding(
            //   padding: const EdgeInsets.only(left: 10),
            //   child: Text(
            //     "${Utils.dateFmt(vc.currentVideo.createdAt ?? '')}发布",
            //     style: TextStyle(
            //         color: COLOR.hexColor("#a1a2a7"), fontSize: 12.sp),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  _buildOneBtn(
    String title,
    String assname, {
    Function()? tap,
  }) {
    return GestureDetector(
      onTap: () {
        if (tap != null) {
          tap();
        }
      },
      child: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              assname,
              width: 24,
              height: 24,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 1),
              child: Text(
                title,
                textAlign: TextAlign.left,
                style: TextStyle(
                  color: const Color.fromRGBO(255, 255, 255, 0.8),
                  fontSize: 12.sp,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  _buildBtns() {
    return Padding(
      padding: EdgeInsets.fromLTRB(5.w, 16, 5.w, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildOneBtn(
            Utils.numFmt(vc.currentVideo.fakeLikes ?? 0),
            (vc.currentVideo.like ?? false)
                ? AppImagePath.player_like_y
                : AppImagePath.player_like,
            tap: () {
              vc.likeAction();
            },
          ),
          // GetPlatform.isWeb
          //     ? const SizedBox(
          //         height: 0,
          //       )
          //     : _buildOneBtn(
          //         "下载",
          //         "download",
          //         tap: () {
          //           //  to do m3u8downloader.download......
          //         },
          //       ),
          _buildOneBtn(
            (vc.currentVideo.favorite ?? false) ? "已收藏" : "收藏",
            (vc.currentVideo.favorite ?? false)
                ? AppImagePath.player_collect_y
                : AppImagePath.player_collect,
            tap: () {
              vc.collectAction();
            },
          ),
        ],
      ),
    );
  }

  _buildAds() {
    return const IconAd(
      adress: AdPlaceNameEnum.MULTIPLE_ICONS,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAds(),
            _buildSmallAd(),
            _buildTitle(),
            _buildTags(),
            _buildLogo(),
            _buildBtns(),
          ],
        ),
      ),
    );
  }
}
