import 'package:f69_app/components/base_refresh/base_refresh_widget.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/mine/favorite/controllers/favorite_page_controller.dart';
import 'package:f69_app/views/mine/favorite/views/resource_item.dart';
import 'package:f69_app/views/resource/resource_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class FavoriteResourcePage extends GetView<FavoritePageController> {
  const FavoriteResourcePage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.currentTabIndex.value = 1;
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
        return ResourceItem(
          resource: controller.resources[index],
          index: index,
        ).onOpaqueTap(() {
          if (!controller.visible.value) {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ResourceDetailViewPage(
                        id: controller.resources[index].resourceId!)));
          }
        });
      },
      itemCount: controller.resources.length,
    ).baseMarginHorizontal;
  }
}
