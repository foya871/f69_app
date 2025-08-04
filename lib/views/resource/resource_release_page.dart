import 'package:f69_app/assets/dimens.dart';
import 'package:f69_app/assets/styles.dart';
import 'package:f69_app/components/resource_cell/resource_topic_cell.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/resource/resource_release_controller.dart';
import 'package:f69_app/views/resource/resource_release_image_view.dart';
import 'package:f69_app/views/resource/resource_release_video_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../utils/color.dart';

class ResourceReleasePage extends StatefulWidget {
  const ResourceReleasePage({super.key});

  @override
  State<ResourceReleasePage> createState() => _ResourceReleasePageState();
}

class _ResourceReleasePageState extends State<ResourceReleasePage> {
  String tag = 'ResourceReleasePage';

  RxInt page = 1.obs;

  ResourceReleaseController controller = Get.find<ResourceReleaseController>();
  @override
  Widget build(BuildContext context) {
    controller.resource.value.dynamicType = 1;
    return Scaffold(
        appBar: _buildAppBar(),
        backgroundColor: Styles.color.bgColor,
        body: _buildBody());
  }

  AppBar _buildAppBar() {
    return AppBar(
        backgroundColor: COLOR.hexColor('#110e1f'),
        iconTheme: IconThemeData(color: COLOR.hexColor('#fff')),
        title: Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 48.w,
                ),
                Text(
                  '图文贴',
                  style: kTextStyle(
                      page.value == 1
                          ? COLOR.hexColor('#fff')
                          : const Color.fromRGBO(255, 255, 255, 0.6),
                      fontsize: Dimens.d_17,
                      weight:
                          page.value == 1 ? FontWeight.w600 : FontWeight.w400),
                ).onTap(() {
                  if (page.value != 1) {
                    page.value = 1;
                    controller.resource.value.dynamicType = 1;
                    controller.clearTopicSelected();
                  }
                }),
                SizedBox(
                  width: 30.w,
                ),
                Text(
                  '视频贴',
                  style: kTextStyle(
                      page.value == 2
                          ? COLOR.hexColor('#fff')
                          : const Color.fromRGBO(255, 255, 255, 0.6),
                      fontsize: Dimens.d_17,
                      weight:
                          page.value == 2 ? FontWeight.w600 : FontWeight.w400),
                ).onTap(() {
                  if (page.value != 2) {
                    page.value = 2;
                    controller.resource.value.dynamicType = 2;
                    controller.clearTopicSelected();
                  }
                }),
              ],
            )));
  }

  _buildBody() {
    return Flex(
      direction: Axis.vertical,
      children: [
        Expanded(
          child: CustomScrollView(
            slivers: [
              Container(
                width: 340.w,
                height: 74.w,
                margin: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                    color: COLOR.hexColor("#1c182d"),
                    borderRadius: BorderRadius.circular(6.w)),
                child: TextField(
                  focusNode: controller.titleNode,
                  controller: controller.titleEditingController,
                  maxLines: 3,
                  keyboardType: TextInputType.text,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13.w,
                  ),
                  decoration: InputDecoration(
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 10.w, horizontal: 10.w),
                    hintText: '请填写标题（必填）',
                    counterText: '',
                    hintStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 13.w,
                    ),
                    border: InputBorder.none,
                  ),
                  onChanged: (text) {
                    controller.resource.value.title = text;
                  },
                ),
              ).sliver,
              Container(
                width: 340.w,
                height: 260.w,
                margin: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                    color: COLOR.hexColor("#1c182d"),
                    borderRadius: BorderRadius.circular(6.w)),
                child: TextField(
                  focusNode: controller.contentNode,
                  controller: controller.contentEditingController,
                  maxLines: 10,
                  keyboardType: TextInputType.text,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13.w,
                  ),
                  decoration: InputDecoration(
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 10.w, horizontal: 10.w),
                    hintText: '请输入内容（选填）',
                    counterText: '',
                    hintStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 13.w,
                    ),
                    border: InputBorder.none,
                  ),
                  onChanged: (text) {
                    controller.resource.value.contentText = text;
                  },
                ),
              ).sliver,
              _buildPrice(),
              Row(
                children: <Widget>[
                  Text(
                    '#选择社区话题',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15.w,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Obx(() => Text(
                        '（最多选${page.value}个）',
                        style: TextStyle(
                          color: const Color.fromRGBO(255, 255, 255, 0.6),
                          fontSize: 11.w,
                        ),
                      ).marginOnly(left: 5.w)),
                ],
              )
                  .marginOnly(top: 16.w, bottom: 12.w, left: 10.w, right: 10.w)
                  .sliver,
              _buildTopicItems(),
              ResourceReleaseImageView(controller: controller).sliver,
              Obx(() => page.value == 2
                  ? ResourceReleaseVideoView(
                      controller: controller,
                    )
                  : Container()).sliver,
              Container(
                height: 96.w,
              ).sliver,
            ],
          ),
        ),
        _buildBottom(),
      ],
    );
  }

  _buildBottom() {
    return Padding(
        padding: EdgeInsets.only(bottom: 34.w),
        child: Container(
          width: 340.w,
          height: 40.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: COLOR.hexColor('#eb29c6'),
            borderRadius: BorderRadius.circular(40.w),
          ),
          child: Text("发布",
              style: kTextStyle(COLOR.hexColor('#fff'),
                  fontsize: Dimens.d_17, weight: FontWeight.w600),
              textAlign: TextAlign.center),
        )).onTap(() {
      controller.release();
    });
  }

  Widget _buildPrice() {
    return Obx(() {
      return page.value == 1
          ? SizedBox.shrink()
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: [
                    Text(
                      '设置金币',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 15.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '（不设置金币则视为免费）',
                      style: TextStyle(
                        color: Color.fromRGBO(255, 255, 255, 0.6),
                        fontSize: 11.w,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 340.w,
                  height: 48.w,
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                    color: COLOR.hexColor("#1c182d"),
                    borderRadius: BorderRadius.circular(6.w),
                  ),
                  child: TextField(
                    focusNode: controller.priceNode,
                    controller: controller.priceEditingController,
                    minLines: 1,
                    maxLines: 1,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      controller.moneyInputFormatter,
                      LengthLimitingTextInputFormatter(3),
                    ],
                    style: TextStyle(
                      color: COLOR.white,
                      fontSize: 13.w,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: InputDecoration(
                      // contentPadding:
                      //     EdgeInsets.symmetric(vertical: 1.w, horizontal: 0.w),
                      hintText: '建议1-100金币，不设置则免费',
                      counterText: '',
                      hintStyle: TextStyle(
                        color: COLOR.white,
                        fontSize: 13.w,
                        fontWeight: FontWeight.w400,
                      ),
                      border: InputBorder.none,
                      prefixText: '¥',
                    ),
                    onChanged: (text) {
                      if (text.isNotEmpty) {
                        controller.resource.value.price =
                            double.tryParse(text) ?? 0.0;
                      } else {
                        controller.resource.value.price = 0.0;
                      }
                    },
                  ),
                ).marginOnly(top: 9.w),
              ],
            ).marginOnly(top: 10.w, left: 10.w, right: 10.w);
    }).sliver;
  }

  Widget _buildTopicItems() {
    return Obx(() {
      return Wrap(
        alignment: WrapAlignment.start,
        children: List.generate(controller.topics.length, (index) {
          return ResourceTopicCell(
            data: controller.topics[index],
            controller: controller,
          ).onOpaqueTap(() {
            controller.addTopic(controller.topics[index]);
          });
        }).toList(),
      ).sliver;
    });
  }
}
