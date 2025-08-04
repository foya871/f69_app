import 'package:f69_app/components/ad_banner/text_ad.dart';
import 'package:f69_app/components/base_page/base_loading_widget.dart';
import 'package:f69_app/model/community/comment_send_model.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/community/controllers/community_detail_page_controller.dart';
import 'package:f69_app/views/community/views/comment_list.dart';
import 'package:f69_app/views/community/views/community_bottom_cell.dart';
import 'package:f69_app/views/community/views/community_info_cell.dart';
import 'package:f69_app/views/community/views/community_reward_dialog.dart';
import 'package:f69_app/views/community/views/community_top_cell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../generate/app_image_path.dart';

class CommunityDetailPage extends GetView<CommunityDetailPageController> {
  const CommunityDetailPage({super.key});

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: IconThemeData(color: COLOR.white),
      backgroundColor: COLOR.transparent,
      titleSpacing: 0,
      title: Text(
        '帖子详情',
        style: TextStyle(
          color: COLOR.white,
          fontSize: 17.w,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildTop() {
    return Obx(() {
      return CommunityTopCell(
        data: controller.community.value,
      );
    });
  }

  Widget _buildTitle() {
    return Obx(() {
      return Text(
        controller.community.value.title ?? '',
        style: TextStyle(
          color: COLOR.white,
          fontSize: 16.w,
        ),
      ).marginOnly(top: 10.w, bottom: 15.w);
    });
  }

  Widget _buildContent() {
    return Obx(() {
      return SliverPadding(
        padding: EdgeInsets.only(bottom: 10.w),
        sliver: SliverList.builder(
            itemCount: controller.communityInfoList.length,
            itemBuilder: (context, index) {
              return CommunityInfoCell(
                data: controller.communityInfoList[index],
                pictures: controller.pictures,
                community: controller.community.value,
              );
            }),
      );
    });
  }

  Widget _buildComment() {
    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              '全部评论',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 17.w,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBottom() {
    return ValueListenableBuilder(
      valueListenable: controller.showComm,
      builder: (context, value, child) {
        return Container(
          padding: EdgeInsets.all(10.w),
          color: COLOR.themBgColor,
          child: Row(
            children: <Widget>[
              Visibility(
                visible: !value,
                maintainState: true,
                child: Container(
                  width: 340.w,
                  height: 36.w,
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                      color: COLOR.color_1c182d,
                      borderRadius: BorderRadius.circular(20.w)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '说点什么…',
                        style: TextStyle(
                          color: COLOR.white50,
                          fontSize: 13.w,
                        ),
                      ).marginOnly(left: 15.w),
                      Image.asset(
                        AppImagePath.community_comment_send,
                        width: 20.w,
                        height: 18.w,
                        fit: BoxFit.fill,
                      ).marginOnly(right: 20.w),
                    ],
                  ),
                ).onOpaqueTap(() {
                  controller.showComm.value = true;
                  controller.focusNode.requestFocus();
                }),
              ),
              Visibility(
                visible: value,
                maintainState: true,
                child: Row(
                  children: <Widget>[
                    Container(
                      width: 280.w,
                      height: 36.w,
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                          color: COLOR.color_1c182d,
                          borderRadius: BorderRadius.circular(20.w)),
                      child: ValueListenableBuilder(
                          valueListenable: controller.defaultText,
                          builder: (context, value, child) {
                            return TextField(
                              focusNode: controller.focusNode,
                              maxLines: 1,
                              style: TextStyle(
                                  color: Colors.white, fontSize: 13.w),
                              controller: controller.commTextController,
                              onSubmitted: (value) {
                                controller.params.value.content = value;
                              },
                              decoration: InputDecoration(
                                  contentPadding:
                                      EdgeInsets.only(bottom: 11.w, left: 15.w),
                                  hintText: value,
                                  hintStyle: TextStyle(
                                    color: COLOR.white50,
                                    fontSize: 13.w,
                                  ),
                                  enabledBorder: const UnderlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color.fromRGBO(0, 0, 0, 0))),
                                  focusedBorder: const UnderlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color.fromRGBO(0, 0, 0, 0)))),
                            );
                          }),
                    ),
                    Image.asset(
                      AppImagePath.community_comment_send,
                      width: 20.w,
                      height: 18.w,
                      fit: BoxFit.fill,
                    ).onOpaqueTap(() {
                      controller.handleComment();
                    }).marginOnly(left: 12.w),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future vipDialog(BuildContext context, String str, bool isPop) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Container(
            width: 265.w,
            height: 157.w,
            decoration: BoxDecoration(
              color: COLOR.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: <Widget>[
                Text(
                  '温馨提示',
                  style: TextStyle(
                    color: COLOR.color_333333,
                    fontSize: 15.w,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(top: 20.w),
                Text(
                  str,
                  style: TextStyle(
                    color: COLOR.color_666666,
                    fontSize: 14.w,
                  ),
                ).marginOnly(top: 15.w),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: COLOR.color_eeeeee,
                          borderRadius: BorderRadius.circular(20.w),
                        ),
                        child: Center(
                          child: Text(
                            '取消',
                            style: TextStyle(
                              color: COLOR.color_666666,
                              fontSize: 14.w,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                        if (isPop) {
                          Navigator.pop(context);
                        }
                      }),
                    ),
                    SizedBox(
                      width: 20.w,
                    ),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: COLOR.color_eb29c6,
                          borderRadius: BorderRadius.circular(20.w),
                        ),
                        child: Center(
                          child: Text(
                            '会员升级',
                            style: TextStyle(
                              color: COLOR.white,
                              fontSize: 14.w,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ).onOpaqueTap(() async {
                        await Get.toVip();
                        if (controller.us.vipType! > 0) {
                          Navigator.pop(Get.context!);
                        }
                      }),
                    ),
                  ],
                ).marginOnly(left: 15.w, top: 20.w, right: 15.w),
              ],
            ),
          ),
        );
      },
    );
  }

  Future goldDialog(BuildContext context, double gold) {
    return showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      builder: (context) {
        return Container(
          width: double.infinity,
          height: 290.w,
          decoration: BoxDecoration(
            color: COLOR.white,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12.w),
                topRight: Radius.circular(12.w)),
          ),
          child: Column(
            children: <Widget>[
              Stack(
                alignment: Alignment.centerRight,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          '确认支付',
                          style: TextStyle(
                            color: COLOR.color_333333,
                            fontSize: 16.w,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                  Icon(
                    Icons.close,
                    size: 25.w,
                    color: COLOR.color_333333,
                  ).marginOnly(right: 15.w).onOpaqueTap(() {
                    Navigator.pop(context);
                    Navigator.pop(context);
                  }),
                ],
              ).marginOnly(top: 15.w),
              Text(
                '支持原创，支持作者',
                style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 15.w,
                  fontWeight: FontWeight.w500,
                ),
              ).marginOnly(top: 35.w),
              Text(
                '您的付费是作者创作更好内容的动力',
                style: TextStyle(
                  color: COLOR.color_666666,
                  fontSize: 14.w,
                ),
              ).marginOnly(top: 10.w),
              Text(
                '$gold金币',
                style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 24.w,
                  fontWeight: FontWeight.w500,
                ),
              ).marginOnly(top: 35.w),
              Container(
                width: double.infinity,
                height: 42.w,
                decoration: BoxDecoration(
                  color: COLOR.color_eb29c6,
                  borderRadius: BorderRadius.circular(20.w),
                ),
                child: Center(
                  child: Text(
                    '确认支付',
                    style: TextStyle(
                      color: COLOR.white,
                      fontSize: 14.w,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              )
                  .marginOnly(left: 15.w, top: 45.w, right: 15.w)
                  .onOpaqueTap(() async {
                final result = await controller
                    .buyCommunity(controller.community.value.dynamicId ?? 0);
                if (result) {
                  Navigator.pop(Get.context!);
                } else {
                  showRechargeDialog(Get.context!);
                }
              }),
            ],
          ),
        );
      },
    );
  }

  Future showRechargeDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Container(
            width: 282.w,
            height: 157.w,
            decoration: BoxDecoration(
              color: COLOR.white,
              borderRadius: BorderRadius.circular(12.w),
            ),
            child: Column(
              children: <Widget>[
                Text(
                  '支付失败',
                  style: TextStyle(
                    color: COLOR.color_333333,
                    fontSize: 15.w,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(top: 20.w),
                Text(
                  '金币不足暂时无法购买',
                  style: TextStyle(
                    color: COLOR.color_828282,
                    fontSize: 13.w,
                  ),
                ).marginOnly(top: 8.w),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: COLOR.color_eeeeee,
                          borderRadius: BorderRadius.circular(20.w),
                        ),
                        child: Center(
                          child: Text(
                            '取消',
                            style: TextStyle(
                              color: COLOR.color_666666,
                              fontSize: 15.w,
                            ),
                          ),
                        ),
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                      }),
                    ),
                    SizedBox(
                      width: 20.w,
                    ),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: COLOR.color_eb29c6,
                          borderRadius: BorderRadius.circular(20.w),
                        ),
                        child: Center(
                          child: Text(
                            '立即充值',
                            style: TextStyle(
                              color: COLOR.white,
                              fontSize: 15.w,
                            ),
                          ),
                        ),
                      ).onOpaqueTap(() {
                        Navigator.pop(context);
                        Get.toWallet();
                      }),
                    ),
                  ],
                ).marginOnly(left: 15.w, top: 28.w, right: 15.w),
              ],
            ),
          ),
        );
      },
    );
  }

  Future rewardDialog(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return SingleChildScrollView(
          child: Obx(() {
            return CommunityRewardDialog(
              dynamicId: controller.community.value.dynamicId ?? 0,
            );
          }),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Stack(
        children: <Widget>[
          Column(
            children: <Widget>[
              Expanded(
                child: CustomScrollView(
                  slivers: <Widget>[
                    _buildTop().sliver,
                    _buildTitle().sliver,
                    _buildContent(),
                    Obx(() {
                      return CommunityBottomCell(
                        data: controller.community.value,
                        isDetail: true,
                      ).marginOnly(bottom: 10.w).sliver;
                    }),
                    Divider(
                      height: 2.w,
                      color: COLOR.color_1c182d,
                    ).marginOnly(bottom: 15.w).sliver,
                    Image.asset(
                      AppImagePath.community_community_reward,
                      width: 156.w,
                      height: 40.w,
                    ).marginOnly(bottom: 20.w).onOpaqueTap(() {
                      rewardDialog(context);
                    }).sliver,
                    const TextAd(adress: AdPlaceNameEnum.COMMUNITY_WORD_INSERT)
                        .marginOnly(bottom: 20.w)
                        .sliver,
                    _buildComment().sliver,
                    CommentList(
                      reply: (CommentSendModel v, String nick) {
                        controller.defaultText.value = '回复@$nick';
                        controller.params.value = v;
                        controller.focusNode.requestFocus();
                      },
                      gossipId: controller.dynamicId.value,
                      type: CommentTypeEnumValue.topic,
                    ),
                  ],
                ).marginOnly(left: 16.w, right: 16.w),
              ),
              _buildBottom(),
              Obx(() {
                if (controller.shouldShowDialog.value == 1) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    vipDialog(context, '成为VIP观看该帖子', true);
                  });
                } else if (controller.shouldShowDialog.value == 2) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    goldDialog(
                        context, controller.community.value.price ?? 0.0);
                  });
                }
                return const SizedBox.shrink();
              }),
            ],
          ).onOpaqueTap(() {
            controller.focusNode.unfocus();
          }),
          Obx(() {
            return controller.community.value.dynamicId == 0
                ? Container(
                    color: COLOR.themBgColor,
                    child: const BaseLoadingWidget(),
                  )
                : const SizedBox.shrink();
          }),
        ],
      ),
    );
  }
}
