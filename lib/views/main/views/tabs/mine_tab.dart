/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:34:39
 * @LastEditTime: 2024-08-26 09:58:30
 * @LastEditors: hanfeng
 * @Description: 
 * @FilePath: /f69_app/lib/src/modules/main/views/tabs/mine_tab.dart
 */
import 'package:f69_app/assets/styles.dart';
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/components/ad_banner/insert_ad.dart';
import 'package:f69_app/components/keep_alive_wrapper.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/services/user_service.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/mine/frontpage/controller/mine_index_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../components/ad_banner/universal_banner.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/utils.dart';
import '../../../mine/frontpage/gradien_button.dart';
import '../../../mine/frontpage/mine_navigation.dart';
import '../../../mine/frontpage/minenavigation_bottom.dart';

class MineTab extends StatelessWidget {
  const MineTab({super.key});

  Widget _buildAIEntry() => Image.asset(
        AppImagePath.mine_ai_banner_entry,
        width: double.infinity,
        height: 92.w,
      ).onTap(() => Get.toAiHome());

  @override
  Widget build(BuildContext context) {
    final bgColor = Styles.color.bgColor;
    final service = Get.find<UserService>();

    void onClick(int index) {
      switch (index) {
        case 1:
          Get.toNamed(Routes.edituserinfo);
          break;
        case 2:
          Get.toNamed(Routes.loginregist);
          break;
      }
    }

    return SafeArea(
        child: Scaffold(
      backgroundColor: bgColor,
      body: SingleChildScrollView(
        padding:
            EdgeInsets.only(top: 65.w, left: 10.w, right: 10.w, bottom: 25.w),
        child: GetBuilder<MineIndexController>(
          init: MineIndexController(),
          builder: (controller) {
            return KeepAliveWrapper(
              child: Obx(() => Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: <Widget>[
                        Visibility(
                          visible: service.user.loginStatus == 2 ? false : true,
                          child: InkWell(
                            highlightColor: bgColor,
                            splashColor: bgColor,
                            onTap: () => onClick(1),
                            child: Flex(
                                direction: Axis.horizontal,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: <Widget>[
                                  Expanded(
                                    flex: 1,
                                    child: Flex(
                                      direction: Axis.horizontal,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(1.w),
                                          width: 65.w,
                                          height: 65.w,
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.white,
                                          ),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(65.w),
                                            child: ImageView(
                                              src: "${service.user.logo}",
                                              width: double.maxFinite,
                                              height: double.maxFinite,
                                              defaultPlace:
                                                  AppImagePath.mine_base_ic_default,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 10.w),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            ConstrainedBox(
                                              constraints: BoxConstraints(
                                                maxWidth:
                                                    ScreenUtil().screenWidth -
                                                        110,
                                              ),
                                              child: Text(
                                                controller.userInfo.nickName ??
                                                    '游客0000',
                                                style: TextStyle(
                                                  fontSize: 18.sp,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 3.w),
                                            Text(
                                              '剩余${service.user.freeWatches! - service.user.watched! > 0 ? service.user.freeWatches! - service.user.watched! : 0}次观影次数',
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  FittedBox(
                                    child: Image(
                                      image: const AssetImage(
                                          AppImagePath.mine_img_mine_right),
                                      width: 7.w,
                                      height: 12.w,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ]),
                          ),
                        ),
                        Visibility(
                          visible: service.user.loginStatus == 2 ? true : false,
                          child: InkWell(
                            highlightColor: bgColor,
                            splashColor: bgColor,
                            onTap: () => onClick(2),
                            child: Flex(
                                direction: Axis.horizontal,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: <Widget>[
                                  Expanded(
                                    flex: 1,
                                    child: Flex(
                                      direction: Axis.horizontal,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(1.w),
                                          width: 65.w,
                                          height: 65.w,
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.white,
                                          ),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(65.w),
                                            child: Image.asset(
                                              width: double.maxFinite,
                                              height: double.maxFinite,
                                              AppImagePath.mine_base_ic_default,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 10.w),
                                        Text(
                                          '注册/登录',
                                          style: TextStyle(
                                            fontSize: 20.sp,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  FittedBox(
                                    child: Image(
                                      image: const AssetImage(
                                          AppImagePath.mine_img_mine_right),
                                      width: 7.w,
                                      height: 12.w,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ]),
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(top: 20.w)),
                        _buildAIEntry(),
                        10.verticalSpaceFromWidth,
                        Flex(
                          direction: Axis.horizontal,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: <Widget>[
                            GradienButton(
                              textTitle: '会员中心',
                              textContent: service.user.loginStatus == 2
                                  ? '你还未开通会员'
                                  : service.user.expiredVip!.isEmpty
                                      ? "你还未开通会员"
                                      : '${Utils.dateFmt(service.user.expiredVip!, [
                                              "yyyy",
                                              "-",
                                              "mm",
                                              "-",
                                              "dd"
                                            ])}到期',
                              colorOne: '#8e1db9',
                              colorTwo: '#7329d3',
                              imgSource: service.user.loginStatus == 2
                                  ? AppImagePath.mine_img_vip_open
                                  : service.user.vipType! > 0
                                      ? AppImagePath.mine_img_vip_upgrade
                                      : AppImagePath.mine_img_vip_open,
                              type: 1,
                              service: service,
                            ),
                            SizedBox(width: 7.w),
                            Obx(
                              () => GradienButton(
                                textTitle: '充值金币',
                                textContent: service.user.loginStatus == 2
                                    ? '余额:0'
                                    : '余额:${service.assets.gold}',
                                colorOne: '#cc941d',
                                colorTwo: '#d9802c',
                                imgSource: AppImagePath.mine_img_wallet_open,
                                type: 2,
                                service: service,
                              ),
                            ),
                          ],
                        ),
                        // Padding(padding: EdgeInsets.only(top: 10.w)),
                        // DailySignIn(controller, service),
                        SizedBox(height: 10.w),
                        MineNavigation(service),
                        SizedBox(height: 10.w),
                        // InsertAd(adress: AdPlaceNameEnum.SEARCH_BANNER),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 10),
                          child: UniversalBanner(
                              adress: AdPlaceNameEnum.SEARCH_BANNER),
                        ),
                        MinenavigationBottom(service),
                      ])),
            );
          },
        ),
      ),
    ));
  }
}
