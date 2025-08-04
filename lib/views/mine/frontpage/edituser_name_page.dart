import 'package:f69_app/components/easy_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../assets/styles.dart';
import '../../../components/common_permission_alert.dart';
import '../../../routes/routes.dart';
import '../../../utils/color.dart';
import 'controller/edit_userinfo_controller.dart';

/// 编辑名字
class EdituserNamePage extends StatelessWidget {
  const EdituserNamePage({super.key});

  @override
  Widget build(BuildContext context) {
    final bgColor = Styles.color.bgColor;

    void onBackClick() {
      Navigator.pop(context);
    }

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        leading: IconButton(
          iconSize: 20.w,
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
          ),
          onPressed: () => onBackClick(),
        ),
        title: Text("编辑资料",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 17.sp,
              fontWeight: FontWeight.w500,
            )),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(color: COLOR.hexColor("#4d393549"))),
            ),
          ),
        ),
      ),
      body: GetBuilder<EditUserInfoController>(
          init: EditUserInfoController(),
          builder: (controller) {
            return EditUserNameChild(controller);
          }),
    );
  }
}

class EditUserNameChild extends StatefulWidget {
  final EditUserInfoController controller;

  const EditUserNameChild(this.controller, {super.key});

  @override
  State<StatefulWidget> createState() => EditUserNameChildState(controller);
}

class EditUserNameChildState extends State<EditUserNameChild> {
  TextEditingController contentController = TextEditingController();

  final EditUserInfoController controller;

  EditUserNameChildState(this.controller);

  void onSaveClick() {
    if (contentController.text.isEmpty) {
      EasyToast.show('请输入名字');
      return;
    }
    if (!controller.us.isVIP) {
      permission_alert(Get.context!, desc: "您还不是会员,会员才可以修改！", oktitle: "去开通",
          okAction: () {
        Get.toVip();
      });
      return;
    }
    controller.postModifyInfo(contentController.text, "");
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        padding:
            EdgeInsets.only(left: 10.w, right: 10.w, top: 10.w, bottom: 30.w),
        height: double.maxFinite,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "我的名字",
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: Colors.white60,
                    ),
                  ),
                  Padding(padding: EdgeInsets.only(top: 14.w)),
                  TextField(
                    controller: contentController,
                    maxLength: 8,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15.sp,
                    ),
                    decoration: InputDecoration(
                      hintText: '${controller.userInfo.nickName}',
                      helperText: '名字30天内可修改1次，名字最多8个字',
                      hintStyle: TextStyle(
                        color: Colors.white60,
                        fontSize: 15.sp,
                      ),
                      helperStyle: TextStyle(
                        color: Colors.white60,
                        fontSize: 13.sp,
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: COLOR.hexColor('#12ffffff'),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: () => onSaveClick(),
              child: Container(
                width: double.maxFinite,
                height: 40.w,
                decoration: BoxDecoration(
                  color: COLOR.hexColor('#eb29c6'),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Flex(
                  direction: Axis.horizontal,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "保存",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ));
  }
}
