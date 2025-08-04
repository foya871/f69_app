import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/model/community/community_model.dart';
import 'package:f69_app/model/community/community_video_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../generate/app_image_path.dart';

class CommunityPictureCell extends StatelessWidget {
  CommunityPictureCell({
    super.key,
    required this.data,
    required this.width,
    required this.height,
  });

  final CommunityModel data;
  final int width;
  final int height;
  late CommunityVideoModel videoBean = CommunityVideoModel.fromJson({});
  late List<String> images = [];
  late bool hasVideo = false;
  late String coverImg = '';

  void setPicture() {
    if (data.images != null) {
      images.addAll(data.images!);
      if (images.length > 8) {
        images = images.sublist(0, 8);
      }
    }

    if (data.video != null) {
      videoBean = data.video!;
      hasVideo = true;
      coverImg = videoBean.coverImg ?? '';
      images.add(coverImg);
    }
  }

  @override
  Widget build(BuildContext context) {
    setPicture();
    return images.isNotEmpty
        ? images.length == 1
            ? Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  ImageView(
                    src: images[0] ?? '',
                    width: 340.w,
                    height: 180.w,
                    borderRadius: BorderRadius.circular((6.w)),
                  ),
                  if (hasVideo)
                    Image.asset(
                      AppImagePath.community_community_video_play,
                      width: 28.w,
                      height: 28.w,
                    ),
                ],
              )
            : Wrap(
                spacing: 5.w,
                runSpacing: 5.w,
                children: images.asMap().entries.map((e) {
                  return e.key == images.length - 1
                      ? Stack(
                          alignment: Alignment.center,
                          children: <Widget>[
                            ImageView(
                              src: e.value,
                              width: width.w,
                              height: width.w,
                              borderRadius: BorderRadius.circular((6.w)),
                            ),
                            if (hasVideo)
                              Image.asset(
                                AppImagePath.community_community_video_play,
                                width: 28.w,
                                height: 28.w,
                              ),
                          ],
                        )
                      : ImageView(
                          src: e.value,
                          width: width.w,
                          height: width.w,
                          borderRadius: BorderRadius.circular((6.w)),
                        );
                }).toList())
        : const SizedBox.shrink();
  }
}
