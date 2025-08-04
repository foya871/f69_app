import 'package:f69_app/assets/styles.dart';
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/model/community/community_topic_model.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class HotTopicCell extends StatelessWidget {
  const HotTopicCell({
    super.key,
    required this.data,
  });

  final CommunityTopicModel data;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        ImageView(
          src: data.logo ?? '',
          width: 108.w,
          height: 50.w,
          borderRadius: Styles.borderRaidus.xs,
        ),
        Image.asset(
          AppImagePath.community_community_topic_shadow,
          width: 108.w,
          height: 50.w,
        ),
        Column(
          children: <Widget>[
            Text(
              '#${data.name}',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 13.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '${data.postNum}个帖子',
              style: TextStyle(
                color: COLOR.color_cecece,
                fontSize: 12.w,
              ),
            ),
          ],
        ),
      ],
    ).onOpaqueTap(() {
      Get.toTopicDetail(
        name: data.name ?? '',
      );
    });
  }
}
