import 'package:f69_app/components/base_refresh/base_refresh_widget.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/mine/watch/controllers/watch_video_page_controller.dart';
import 'package:f69_app/views/mine/watch/views/video_browse_record_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class WatchVideoPage extends GetView<WatchVideoPageController> {
  const WatchVideoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        appBar: _buildAppBar(context),
        body: Column(
          children: <Widget>[
            Expanded(
              child: BaseRefreshWidget(
                controller,
                child: _buildContentView(context),
              ),
            ),
            _buildBottomView(context),
          ],
        ),
      );
    });
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      leading: Container(
        padding: EdgeInsets.all(20.w),
        child: Image.asset(
          AppImagePath.images_icons_base_ic_back_white,
          width: 9.w,
          height: 16.w,
        ),
      ).onOpaqueTap(() {
        onBackClick(context);
      }),
      title: Text("观看视频",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: COLOR.hexColor("#fff"),
            fontSize: 17.sp,
            fontWeight: FontWeight.w500,
          )),
      centerTitle: true,
      actions: <Widget>[
        Container(
          padding: EdgeInsets.all(15.w),
          child: Text(
            controller.visible.value ? '完成' : '编辑',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: COLOR.hexColor("#fff"),
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ).onOpaqueTap(() {
          controller.visible.value = !controller.visible.value;
          controller.onResetItem();
        }),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(0.5),
        child: Container(
          height: 0.5,
          color: COLOR.hexColor("#393549"),
        ),
      ),
    );
  }

  Widget _buildContentView(BuildContext context) {
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      itemBuilder: (_, index) {
        return VideoBrowseRecordItem(
          video: controller.videos[index],
          index: index,
        ).onOpaqueTap(() {
          if (!controller.visible.value) {
            Get.toPlayVideo(videoId: controller.videos[index].videoId!);
          }
        });
      },
      separatorBuilder: (_, __) => SizedBox(height: 10.w),
      itemCount: controller.videos.length,
    ).baseMarginLtr;
  }

  Widget _buildBottomView(BuildContext context) {
    return Visibility(
        maintainSize: false,
        maintainAnimation: true,
        maintainState: true,
        maintainInteractivity: false,
        visible: controller.visible.value,
        child: Flex(
          direction: Axis.horizontal,
          children: <Widget>[
            Expanded(
              flex: 1,
              child: Row(
                children: <Widget>[
                  Image.asset(
                    controller.allSelect.value
                        ? AppImagePath.mine_icon_video_select
                        : AppImagePath.mine_icon_video_unselect,
                    width: 22.w,
                    height: 22.w,
                  ),
                  SizedBox(width: 6.w),
                  Text(controller.allSelect.value ? '全不选' : '全选',
                      style: TextStyle(
                        color: COLOR.hexColor("#fff"),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      )),
                ],
              ).onOpaqueTap(() {
                controller.allSelect.value = !controller.allSelect.value;
                controller.onAllSelected();
              }),
            ),
            Container(
              width: 100.w,
              height: 40.w,
              decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage(AppImagePath.mine_icon_video_delete),
                      fit: BoxFit.cover,
                      filterQuality: FilterQuality.low)),
              alignment: Alignment.center,
              child: Text('删除',
                  style: TextStyle(
                    color: COLOR.hexColor("#fff"),
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                  )),
            ).onOpaqueTap(() {
              controller.onDeleteItem();
            }),
          ],
        ).baseMarginHorizontal.baseMarginVertical);
  }

  void onBackClick(BuildContext context) {
    Navigator.pop(context);
  }
}
