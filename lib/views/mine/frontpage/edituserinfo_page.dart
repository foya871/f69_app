import 'package:f69_app/components/easy_toast.dart';
import 'package:f69_app/components/image_picker/easy_image_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../assets/styles.dart';
import '../../../components/ImageView.dart';
import '../../../components/common_permission_alert.dart';
import '../../../generate/app_image_path.dart';
import '../../../routes/routes.dart';
import '../../../utils/color.dart';
import 'controller/edit_userinfo_controller.dart';

///编辑资料
class EditUserInfoPage extends StatelessWidget {
  const EditUserInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bgColor = Styles.color.bgColor;

    void onClick(int index) {
      switch (index) {
        case 1:
          Navigator.pop(context);
          break;
        case 2:
          Get.toNamed(Routes.editusername);
          break;
        case 3:
          Get.toNamed(Routes.edituserintroduction);
          break;
        case 4:
          if (Get.find<EditUserInfoController>().userInfo.bindAccount) {
            EasyToast.show("已经设置过账号密码");
            return;
          }
          Get.toNamed(Routes.settingaccountpwd);
          break;
        case 5:
          if (Get.find<EditUserInfoController>().showAccount) {
            Get.find<EditUserInfoController>().setShowAcc();
            Get.toNamed(Routes.accountcredentials);
            return;
          }
          Get.find<EditUserInfoController>().loginOut();
          break;
      }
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
          onPressed: () => onClick(1),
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
            return Container(
              padding: EdgeInsets.only(
                  top: 60.w, left: 10.w, right: 10.w, bottom: 30.w),
              width: double.maxFinite,
              height: double.maxFinite,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        EditUserHeadPage(controller),
                        Padding(padding: EdgeInsets.only(top: 40.w)),
                        InkWell(
                          highlightColor: bgColor,
                          splashColor: bgColor,
                          onTap: () => onClick(2),
                          child: _buldChildContent("名字",
                              "${controller.userInfo.nickName}", "#ffffff"),
                        ),
                        Padding(padding: EdgeInsets.only(top: 30.w)),
                        InkWell(
                          highlightColor: bgColor,
                          splashColor: bgColor,
                          onTap: () => onClick(3),
                          child: _buldChildContent(
                              "简介",
                              controller.userInfo.personSign.isEmpty
                                  ? "点击添加介绍，让大家认识你…"
                                  : controller.userInfo.personSign,
                              "#99ffffff"),
                        ),
                        Padding(padding: EdgeInsets.only(top: 30.w)),
                        InkWell(
                          highlightColor: bgColor,
                          splashColor: bgColor,
                          onTap: () => onClick(4),
                          child:
                              _buldChildContent("账号密码", "设置账号密码", "#99ffffff"),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () => onClick(5),
                    highlightColor: bgColor,
                    splashColor: bgColor,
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
                            "退出登录",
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
              ),
            );
          }),
    );
  }

  Widget _buldChildContent(String title, String content, String colorTxt) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Flex(
          direction: Axis.horizontal,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Flex(
                direction: Axis.horizontal,
                children: [
                  SizedBox(
                    width: 60.w,
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Padding(padding: EdgeInsets.only(left: 14.w)),
                  Text(
                    content,
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: COLOR.hexColor(colorTxt),
                    ),
                  ),
                ],
              ),
            ),
            Image.asset(
              AppImagePath.mine_img_mine_right,
              width: 7.w,
              height: 12.w,
            ),
          ],
        ),
        Padding(padding: EdgeInsets.only(top: 16.w)),
        Container(
          margin: EdgeInsets.only(left: 70.w),
          width: double.maxFinite,
          height: 2.w,
          color: COLOR.hexColor('#12ffffff'),
        ),
      ],
    );
  }
}

class EditUserHeadPage extends StatefulWidget {
  final EditUserInfoController controller;

  const EditUserHeadPage(this.controller, {super.key});

  @override
  State<StatefulWidget> createState() => _EditUserHeadPage(controller);
}

class _EditUserHeadPage extends State<EditUserHeadPage> {
  Uint8List? _imgFile;
  bool isShowCliop = false;
  final EditUserInfoController controller;

  _EditUserHeadPage(this.controller);

  void _showPicker() {
    if (!controller.us.isVIP) {
      permission_alert(context, desc: "您还不是会员,会员才可以修改！", oktitle: "去开通",
          okAction: () {
        Get.toVip();
      });
      return;
    }
    if (kIsWeb) {
      _pickImage(3);
      return;
    }
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return SafeArea(
            child: Container(
              child: Wrap(
                children: <Widget>[
                  ListTile(
                      leading: const Icon(Icons.photo_library),
                      title: const Text('相册'),
                      onTap: () {
                        _pickImage(1);
                        Navigator.of(context).pop();
                      }),
                  ListTile(
                    leading: const Icon(Icons.photo_camera),
                    title: const Text('拍照'),
                    onTap: () {
                      _pickImage(2);
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            ),
          );
        });
  }

  Future<void> _pickImage(int index) async {
    final imageFile = index == 2
        ? await EasyImagePicker.pickSingleImageGrantCamera()
        : await EasyImagePicker.pickSingleImageGrant();
    final bytes = await imageFile?.bytes;
    if (!mounted) return;
    if (bytes != null) {
      setState(() {
        isShowCliop = true;
        _imgFile = bytes;
      });
      controller.postUploadImg(_imgFile!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Styles.color.bgColor,
      splashColor: Styles.color.bgColor,
      onTap: () => _showPicker(),
      child: Container(
        width: double.maxFinite,
        height: 100.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.center,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Visibility(
                    visible: isShowCliop,
                    child: ClipOval(
                      child: _imgFile != null
                          ? Image.memory(
                              _imgFile!,
                              fit: BoxFit.cover,
                              width: 100.w,
                              height: 100.w,
                            )
                          : SizedBox.square(dimension: 100.w),
                    ),
                  ),
                  Visibility(
                    visible: !isShowCliop,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100.w),
                      child: ImageView(
                        src: "${controller.userInfo.logo}",
                        width: 100.w,
                        height: 100.w,
                        defaultPlace: AppImagePath.mine_base_ic_default,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Container(
                    width: 100.w,
                    height: 100.w,
                    decoration: BoxDecoration(
                      color: COLOR.hexColor('#80000000'),
                      shape: BoxShape.circle,
                    ),
                  ),
                  Image.asset(
                    AppImagePath.mine_img_mine_edit_camera,
                    width: 30.w,
                    height: 30.w,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
