import 'package:f69_app/assets/styles.dart';
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/env/environment_service.dart';
import 'package:f69_app/model/community/community_info_model.dart';
import 'package:f69_app/model/community/community_model.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../generate/app_image_path.dart';

class CommunityInfoCell extends StatelessWidget {
  const CommunityInfoCell({
    super.key,
    required this.data,
    required this.pictures,
    required this.community,
  });

  final CommunityInfoModel data;
  final CommunityModel community;
  final List<String> pictures;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: data.dataType == 0
          ? Text(
              data.text ?? '',
              style: TextStyle(
                color: COLOR.white80,
                fontSize: 13.w,
                height: 1.5,
              ),
            ).marginOnly(bottom: 8.w)
          : data.dataType == 1
              ? ImageView(
                  src: data.image ?? '',
                  fit: BoxFit.contain,
                  clipWidth: 480,
                ).marginOnly(bottom: 8.w).onOpaqueTap(() {
                  Get.toImageViewer(pictures);
                })
              : Stack(
                  children: <Widget>[
                    ImageView(
                      src: data.video?.coverImg ?? '',
                      width: double.infinity,
                      height: 180.w,
                      borderRadius: Styles.borderRadius.s,
                    ),
                    Positioned(
                      left: 0,
                      top: 0,
                      right: 0,
                      bottom: 0,
                      child: Center(
                        child: Image.asset(
                          AppImagePath.community_community_video_play,
                          width: 27.w,
                          height: 27.w,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Image.asset(
                        AppImagePath.community_community_shadow,
                        width: double.infinity,
                        height: 38.w,
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Text(
                        Utils.secondsToTime(community.video!.playTime ?? 0),
                        style: TextStyle(
                          fontSize: 12.w,
                          color: COLOR.white,
                        ),
                      ).marginOnly(right: 8.w, bottom: 8.w),
                    ),
                  ],
                ).marginOnly(bottom: 8.w).onOpaqueTap(() {
                  if (data.video == null) return;
                  final video = data.video!;
                  final ww = video.width ?? 0;
                  final w = ww == 0 ? Get.width : ww;

                  final hh = video.height ?? 0;
                  final h = hh == 0 ? Get.height : hh;
                  final asp = w / h;
                  final playPath = Environment.buildAuthPlayUrlString(
                      videoUrl: video.videoUrl, authKey: video.authKey);
                  Get.toComonVideoPlay(url: playPath);
                }),
    );
  }
}
