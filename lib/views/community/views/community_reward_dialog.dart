import 'package:f69_app/components/easy_toast.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/community/reward_model.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../generate/app_image_path.dart';

class CommunityRewardDialog extends StatefulWidget {
  const CommunityRewardDialog({
    super.key,
    required this.dynamicId,
  });

  final int dynamicId;

  @override
  State createState() => _CommunityRewardDialogState();
}

class _CommunityRewardDialogState extends State<CommunityRewardDialog> {
  FocusNode focusNode = FocusNode();
  ValueNotifier<String> defaultText = ValueNotifier('请填写金额');
  TextEditingController commTextController = TextEditingController();
  var rewards = <RewardModel>[];
  late int price = 0;

  @override
  void initState() {
    super.initState();
    add();
  }

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }

  Future add() async {
    rewards.add(RewardModel.add(1));
    rewards.add(RewardModel.add(2));
    rewards.add(RewardModel.add(5));
    rewards.add(RewardModel.add(10));
    rewards.add(RewardModel.add(20));
    rewards.add(RewardModel.add(99));
  }

  Future updateReward(int index) async {
    for (int i = 0; i < rewards.length; i++) {
      rewards[i].isSelect = false;
    }
    setState(() {
      rewards[index].isSelect = true;
      price = rewards[index].price ?? 0;
    });
  }

  Future reward() async {
    try {
      final _ = await httpInstance.post(
        url: "community/dynamic/reward",
        body: {
          'dynamicId': widget.dynamicId,
          'rewardGold': price,
        },
      );

      EasyToast.show('打赏成功');
    } catch (e) {
      if (((e as Map))['code'] == 1019) {
        showRechargeDialog();
      }
    }
  }

  void _handleTextChange(String value) {
    setState(() {
      if (value.isNotEmpty) {
        price = int.parse(value);
      }
    });
  }

  Widget _buildInput() {
    return Container(
      width: 332.w,
      height: 44.w,
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
          color: COLOR.color_eeeeee, borderRadius: BorderRadius.circular(5.w)),
      child: TextField(
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'^[1-9]?[0-9]$')),
        ],
        style: TextStyle(
          color: COLOR.color_333333,
          fontSize: 13.w,
        ),
        focusNode: focusNode,
        controller: commTextController,
        onChanged: _handleTextChange,
        onSubmitted: (value) {
          if (value.isNotEmpty) {
            price = int.parse(value);
          }
        },
        decoration: InputDecoration(
            contentPadding: EdgeInsets.only(left: 8.w, bottom: 3.w),
            hintText: defaultText.value,
            hintStyle: TextStyle(
              color: COLOR.color_666666,
              fontSize: 13.w,
            ),
            enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
            focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0)))),
      ),
    ).marginOnly(left: 15.w, top: 10.w, bottom: 10.w);
  }

  Future showRechargeDialog() {
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Container(
            width: 282.w,
            height: 180.w,
            decoration: BoxDecoration(
              color: COLOR.white,
              borderRadius: BorderRadius.circular(12.w),
            ),
            child: Column(
              children: <Widget>[
                Text(
                  '打赏失败',
                  style: TextStyle(
                    color: COLOR.color_333333,
                    fontSize: 15.w,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(top: 30.w),
                Text(
                  '金币不足暂时无法打赏',
                  style: TextStyle(
                    color: COLOR.color_828282,
                    fontSize: 13.w,
                  ),
                ).marginOnly(top: 10.w),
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
                ).marginOnly(left: 25.w, top: 35.w, right: 25.w),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 350.w,
      decoration: BoxDecoration(
        color: COLOR.white,
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12.w), topRight: Radius.circular(12.w)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Expanded(
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    '打赏',
                    style: TextStyle(
                      color: COLOR.color_333333,
                      fontSize: 18.w,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              Image.asset(
                AppImagePath.community_comment_dialog_close,
                width: 22.w,
                height: 22.w,
              ).marginOnly(right: 15.w).onOpaqueTap(() {
                Navigator.pop(context);
              }),
            ],
          ).marginOnly(top: 28.w),
          Wrap(
            spacing: 10.w,
            runSpacing: 10.w,
            children: rewards.asMap().entries.map((e) {
              return Container(
                width: 103.w,
                height: 40.w,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(e.value.isSelect == true
                        ? AppImagePath.community_community_reward_selected
                        : AppImagePath.community_community_reward_default),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Center(
                  child: Text(
                    '${e.value.price}金币',
                    style: TextStyle(
                      color: e.value.isSelect == true
                          ? COLOR.white
                          : COLOR.color_666666,
                      fontSize: 15.w,
                    ),
                  ),
                ),
              ).onOpaqueTap(() {
                updateReward(e.key);
              });
            }).toList(),
          ).marginOnly(left: 15.w, top: 20.w, right: 15.w),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  '自定义金额',
                  style: TextStyle(
                    color: COLOR.color_333333,
                    fontSize: 18.w,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ).marginOnly(top: 20.w),
          _buildInput(),
          Container(
            width: double.infinity,
            height: 42.w,
            decoration: BoxDecoration(
              color: COLOR.color_eb29c6,
              borderRadius: BorderRadius.circular(22.w),
            ),
            child: Center(
              child: Text(
                '确定打赏',
                style: TextStyle(
                  color: COLOR.white,
                  fontSize: 15.w,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          )
              .marginOnly(left: 50.w, top: 15.w, right: 50.w)
              .onOpaqueTap(() async {
            if (price == 0) {
              EasyToast.show('请填写金额');
              return;
            }
            reward();
          }),
        ],
      ),
    ).onOpaqueTap(() {
      focusNode.unfocus();
    });
  }
}
