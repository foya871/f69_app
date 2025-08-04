import 'package:f69_app/components/copy_paste_view.dart';
import 'package:f69_app/components/save_screen/save_screen.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/mine/share/controllers/share_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';

class SharePage extends GetView<SharePageController> {
  final ScreenshotController screenshotController = ScreenshotController();

  SharePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: _buildContentView(context),
    );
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
      title: Text("分享邀请",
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
            "我的分享",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: COLOR.hexColor("#fff"),
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ).onOpaqueTap(() {
          onShareRecordClick(context);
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
    return Obx(() {
      return Column(
        children: <Widget>[
          Screenshot(
            controller: screenshotController,
            child: Container(
              constraints: BoxConstraints(
                minWidth: double.infinity,
                minHeight: 397.w,
              ),
              margin: EdgeInsets.only(left: 15.w, top: 53.w, right: 15.w),
              decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage(AppImagePath.mine_icon_share_bg),
                      fit: BoxFit.cover,
                      filterQuality: FilterQuality.low)),
              child: Column(
                children: <Widget>[
                  Padding(
                    padding:
                        EdgeInsets.only(left: 18.w, top: 38.w, right: 18.w),
                    child: Image.asset(
                      AppImagePath.mine_icon_share_top,
                      fit: BoxFit.cover,
                      filterQuality: FilterQuality.low,
                    ),
                  ),
                  SizedBox(height: 68.w),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        '累计邀请人数：',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '${controller.inviteUserNum.value}人',
                        style: TextStyle(
                          color: COLOR.hexColor('#eb29c6'),
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 18.w),
                  Container(
                    width: 150.w,
                    height: 150.w,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(4)),
                    ),
                    child: Obx(() => QrImageView(
                          data: controller.url.value,
                          version: QrVersions.auto,
                          size: 140.w,
                        )),
                  ),
                  SizedBox(height: 14.w),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        '我的推广码：',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        controller.inviteCode.value,
                        style: TextStyle(
                          color: COLOR.hexColor('#eb29c6'),
                          fontSize: 22.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 30.w),
          Row(
            children: <Widget>[
              SizedBox(width: 20.w),
              Expanded(
                flex: 1,
                child: Container(
                  constraints: BoxConstraints(
                    minWidth: double.infinity,
                    minHeight: 44.w,
                  ),
                  child: Image.asset(AppImagePath.mine_icon_share_save_image,
                          fit: BoxFit.cover, filterQuality: FilterQuality.low)
                      .onOpaqueTap(() {
                    SaveScreen.onCaptureClick(context, screenshotController);
                  }),
                ),
              ),
              SizedBox(width: 20.w),
              Expanded(
                flex: 1,
                child: Container(
                  constraints: BoxConstraints(
                    minWidth: double.infinity,
                    minHeight: 44.w,
                  ),
                  child: Image.asset(AppImagePath.mine_icon_share_copy_link,
                          fit: BoxFit.cover, filterQuality: FilterQuality.low)
                      .onOpaqueTap(() {
                    CopyPasteView.copy(controller.url.value);
                  }),
                ),
              ),
              SizedBox(width: 20.w),
            ],
          ),
        ],
      );
    });
  }

  void onBackClick(BuildContext context) {
    Navigator.pop(context);
  }

  void onShareRecordClick(BuildContext context) {
    Get.toNamed(Routes.shareRecord);
  }
}
