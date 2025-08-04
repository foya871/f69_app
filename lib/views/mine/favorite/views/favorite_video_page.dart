import 'package:f69_app/components/base_refresh/base_refresh_widget.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/mine/favorite/controllers/favorite_page_controller.dart';
import 'package:f69_app/views/mine/favorite/views/video_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class FavoriteVideoPage extends GetView<FavoritePageController> {
  const FavoriteVideoPage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.currentTabIndex.value = 0;
    return Obx(() {
      return BaseRefreshWidget(
        controller,
        child: _buildContentView(context),
      );
    });
  }

  Widget _buildContentView(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8.w,
        childAspectRatio: 1.31,
      ),
      itemBuilder: (_, index) {
        return VideoItem(
          video: controller.videos[index],
          index: index,
        ).onOpaqueTap(() {
          if (!controller.visible.value) {
            Get.toPlayVideo(videoId: controller.videos[index].videoId!);
          }
        });
      },
      itemCount: controller.videos.length,
    ).baseMarginHorizontal;
  }
}
