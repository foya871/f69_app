import 'package:f69_app/components/keep_alive_wrapper.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/mine/recharge/controllers/recharge_page_controller.dart';
import 'package:f69_app/views/mine/recharge/views/recharge_card_item.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class RechargePage extends GetView<RechargePageController> {
  const RechargePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: Column(
        children: <Widget>[
          Expanded(
            child: _buildContentView(context),
          ),
          _buildBottomView(context),
        ],
      ),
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
      title: Text("充值金币",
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
            "记录",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: COLOR.hexColor("#fff"),
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ).onOpaqueTap(() {
          onRecordClick(context);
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
    return GetBuilder<RechargePageController>(
        init: RechargePageController(),
        builder: (controller) {
          return KeepAliveWrapper(
              child: CustomScrollView(
            slivers: <Widget>[
              SliverToBoxAdapter(
                child: Container(
                  constraints: BoxConstraints(
                    minWidth: double.infinity,
                    minHeight: 70.w,
                  ),
                  margin: EdgeInsets.only(top: 12.w),
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(AppImagePath.mine_icon_recharge_bg),
                          fit: BoxFit.cover,
                          filterQuality: FilterQuality.low)),
                  child: Row(
                    children: [
                      SizedBox(width: 10.w),
                      Text(
                        '金币余额: ${controller.gold}',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    SizedBox(height: 20.w),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          width: 4.w,
                          height: 14.w,
                          margin: EdgeInsets.only(right: 4.w),
                          child: Image.asset(AppImagePath.mine_icon_vip_bg02),
                        ),
                        Text(
                          '选择充值金额',
                          maxLines: 1,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              _buildGoldCardView(context, controller),
              SliverToBoxAdapter(
                child: Column(
                  children: <Widget>[
                    SizedBox(height: 40.w),
                  ],
                ),
              ),
            ],
          ));
        }).baseMarginHorizontal;
  }

  Widget _buildGoldCardView(
      BuildContext context, RechargePageController controller) {
    return SliverGrid(
        delegate: SliverChildBuilderDelegate(
            (_, index) => RechargeCardItem(
                  data: controller.goldVipList[index],
                ).onOpaqueTap(() {
                  controller.onGoldCardItem(index);
                }),
            childCount: controller.goldVipList.length),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 10.w,
            crossAxisSpacing: 8.w,
            childAspectRatio: 108 / 130));
  }

  Widget _buildBottomView(BuildContext context) {
    return Container(
      height: 40.w,
      width: MediaQuery.of(context).size.width,
      margin: EdgeInsets.only(left: 10.w, right: 10.w, bottom: 10.w),
      alignment: Alignment.center,
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage(AppImagePath.mine_icon_recharge_btn),
              fit: BoxFit.cover,
              filterQuality: FilterQuality.low)),
      child: Text(
        '立即充值',
        style: TextStyle(
          color: COLOR.hexColor('#fff'),
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    ).onOpaqueTap(() {
      onShowBottomClick(context);
    });
  }

  void onBackClick(BuildContext context) {
    Navigator.pop(context);
  }

  void onRecordClick(BuildContext context) {
    Get.toNamed(Routes.rechargeRecord);
  }

  void onShowBottomClick(BuildContext context) => controller.onSubmitGold();
}
