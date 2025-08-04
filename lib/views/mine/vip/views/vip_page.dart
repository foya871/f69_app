import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/components/vip_const.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/ad_jump.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/mine/vip/views/countdown_progress_indicator.dart';
import 'package:f69_app/views/mine/vip/views/vip_card_item.dart';
import 'package:f69_app/views/mine/vip/controllers/vip_page_controller.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/views/mine/vip/views/vip_privilege_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class VipPage extends GetView<VipPageController> {
  const VipPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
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
    });
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      leading: Container(
        padding: EdgeInsets.all(20.w),
        child: Image.asset(
          "assets/images/icons/base_ic_back_white.png",
          width: 9.w,
          height: 16.w,
        ),
      ).onOpaqueTap(() {
        onBackClick(context);
      }),
      title: Text("会员中心",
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

  Widget _buildRechargeTips() => Container(
        constraints: BoxConstraints(
          minWidth: double.infinity,
          minHeight: 150.w,
        ),
        margin: EdgeInsets.all(10.w),
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/mine/icon_vip_bg03.png'),
                fit: BoxFit.cover,
                filterQuality: FilterQuality.low),
            borderRadius: BorderRadius.all(Radius.circular(6))),
        child: Column(
          children: <Widget>[
            SizedBox(height: 10.w),
            Text(
              '温馨提示',
              style: TextStyle(
                color: Colors.white,
                fontSize: 17.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 5.w),
            Text(
              '如大额充值成功率较低的问题',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 3.w),
            Text(
              '可以充值其他面额的会员后联系',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 6.w),
            Container(
              width: 122.w,
              height: 30.w,
              decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage('assets/mine/icon_online_service.png'),
                      fit: BoxFit.cover,
                      filterQuality: FilterQuality.low)),
            ),
            SizedBox(height: 6.w),
            Text(
              '补差价升级！',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ).onOpaqueTap(() {
        kOnLineService();
      });

  Widget _buildContentView(BuildContext context) {
    return CustomScrollView(
      slivers: <Widget>[
        _buildTopView(),
        SliverToBoxAdapter(
          child: Column(
            children: [
              // _buildRechargeTips(),
              20.verticalSpaceFromWidth,
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  SizedBox(width: 10.w),
                  Container(
                    width: 4.w,
                    height: 14.w,
                    margin: EdgeInsets.only(right: 4.w),
                    child: Image.asset('assets/mine/icon_vip_bg02.png'),
                  ),
                  Text(
                    '选择会员套餐',
                    maxLines: 1,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 3.w),
            ],
          ),
        ),
        _buildVipCardView(),
        SliverToBoxAdapter(
          child: Column(
            children: [
              SizedBox(height: 12.w),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  SizedBox(width: 10.w),
                  Container(
                    width: 4.w,
                    height: 14.w,
                    margin: EdgeInsets.only(right: 4.w),
                    child: Image.asset('assets/mine/icon_vip_bg02.png'),
                  ),
                  Text(
                    '会员特权',
                    maxLines: 1,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.w),
            ],
          ),
        ),
        _buildVipPrivilegeView(),
        SliverToBoxAdapter(
          child: Column(
            children: <Widget>[
              SizedBox(height: 40.w),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTopView() {
    return SliverToBoxAdapter(
      child: Container(
        constraints: BoxConstraints(
          minWidth: double.infinity,
          minHeight: 70.w,
        ),
        margin: EdgeInsets.only(left: 10.w, top: 12.w, right: 10.w),
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/mine/icon_vip_bg01.png'),
                fit: BoxFit.cover,
                filterQuality: FilterQuality.low)),
        child: Row(
          children: <Widget>[
            SizedBox(width: 15.w),
            Container(
              width: 50.w,
              height: 50.w,
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
              ),
              child: ImageView(
                src: '${controller.logo}',
                width: double.maxFinite,
                height: double.maxFinite,
                defaultPlace: "assets/mine/base_ic_default.png",
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${controller.nickName}',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.sp,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '${VipConst.getVipTypeName(controller.vipType.value)}',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11.sp,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVipCardView() {
    return SliverPadding(
      padding: EdgeInsets.only(left: 10.w, right: 10.w),
      sliver: SliverGrid(
          delegate: SliverChildBuilderDelegate(
            (_, index) => VipCardItemView(
              data: controller.vipCardList[index],
            ).onOpaqueTap(() {
              controller.onVipCardItem(index);
            }),
            childCount: controller.vipCardList.length,
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 0.w,
              crossAxisSpacing: 8.w,
              childAspectRatio: 108 / 168)),
    );
  }

  Widget _buildVipPrivilegeView() {
    return SliverPadding(
      padding: EdgeInsets.only(left: 10.w, right: 10.w),
      sliver: SliverGrid(
          delegate: SliverChildBuilderDelegate(
            (_, index) => VipPrivilegeItemView(
              data: controller.vipPrivilegeList[index],
            ).onOpaqueTap(() {
              controller.onVipCardItem(index);
            }),
            childCount: controller.vipPrivilegeList.length,
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 24.w,
              crossAxisSpacing: 8.w,
              childAspectRatio: 170 / 40)),
    );
  }

  Widget _buildBottomView(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        minWidth: double.infinity,
        minHeight: 83.w,
      ),
      child: Stack(
        children: <Widget>[
          Container(
            height: 42.w,
            width: MediaQuery.of(context).size.width,
            margin: EdgeInsets.only(left: 10.w, right: 10.w, top: 31.w),
            decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage('assets/mine/icon_vip_btn.png'),
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.low)),
            child: SizedBox(
              height: 42.w,
              width: MediaQuery.of(context).size.width,
              child: Row(
                children: <Widget>[
                  SizedBox(width: 40.w),
                  Text(
                    '${controller.cardName}',
                    style: TextStyle(
                      color: COLOR.hexColor('#ffdabe'),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: 7.w),
                  Text(
                    '¥${controller.disPrice.toInt()}',
                    style: TextStyle(
                      color: COLOR.hexColor('#ffdabe'),
                      fontSize: 18.w,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ).onOpaqueTap(() {
            onShowBottomClick(context);
          }),
          if (controller.expiredTime.value > 0)
            Positioned(
                bottom: 52.w,
                left: 20.w,
                child: Container(
                  width: 122.w,
                  height: 31.w,
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(
                              'assets/mine/icon_vip_expired_time.png'),
                          fit: BoxFit.cover,
                          filterQuality: FilterQuality.low)),
                  child: Row(
                    children: <Widget>[
                      Padding(
                        padding: EdgeInsets.only(left: 8.w, bottom: 5.w),
                        child: Text(
                          '限时折扣',
                          style: TextStyle(
                            color: COLOR.hexColor('#110e1f'),
                            fontSize: 12.w,
                            fontWeight: FontWeight.w400,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 3.w, bottom: 5.w),
                        child: CountDownProgressIndicator(
                          controller: CountDownController(),
                          valueColor: Colors.transparent,
                          backgroundColor: Colors.transparent,
                          initialPosition: 0,
                          duration: controller.expiredTime.value ~/ 1000,
                          timeTextStyle: TextStyle(
                            color: COLOR.hexColor("#110e1f"),
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                          ),
                          timeFormatter: (seconds) {
                            return Duration(seconds: seconds)
                                .toString()
                                .split('.')[0]
                                .padLeft(8, '0');
                          },
                        ),
                      ),
                    ],
                  ),
                )),
        ],
      ),
    );
  }

  void onBackClick(BuildContext context) {
    Navigator.pop(context);
  }

  void onRecordClick(BuildContext context) {
    Get.toNamed(Routes.vipRecord);
  }

  void onShowBottomClick(BuildContext context) => controller.onSubmitVip();
}
