import 'package:f69_app/components/easy_toast.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/views/mine/frontpage/controller/login_register_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../assets/styles.dart';

class LoginRegisterPage extends StatelessWidget {
  const LoginRegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bgColor = Styles.color.bgColor;

    void onBackClick() {
      Navigator.pop(context);
    }

    return Stack(
      children: [
        Scaffold(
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
          ),
          body: GetBuilder<LoginRegisterController>(
              init: LoginRegisterController(),
              builder: (controller) {
                return LoginRegisterPageState();
              }),
        ),
        Align(
          alignment: Alignment.topRight,
          child: Image.asset(
            AppImagePath.mine_img_mine_login_bg,
            width: 108.w,
            height: 108.w,
          ),
        ),
      ],
    );
  }
}

class LoginRegisterPageState extends StatefulWidget {
  const LoginRegisterPageState({super.key});

  @override
  State<StatefulWidget> createState() => _LoginRegisterPageState();
}

class _LoginRegisterPageState extends State<LoginRegisterPageState> {
  TextEditingController contentController = TextEditingController();
  TextEditingController contentControllerTwo = TextEditingController();
  String title = "Hi，\n登录后更精彩";
  bool _isRegistVisible = false;
  String tipsTextOne = "没有账号?";
  String tipsTextTwo = "去注册";

  void onCLick(int index) {
    switch (index) {
      case 1:
        if (contentController.text.isEmpty) {
          EasyToast.show('请输入账号名称');
          return;
        }
        if (contentControllerTwo.text.isEmpty) {
          EasyToast.show('请输入密码');
          return;
        }
        Get.find<LoginRegisterController>().postLogin(
            contentController.text.trim(), contentControllerTwo.text.trim());
        break;
      case 2:
        if (contentController.text.isEmpty) {
          EasyToast.show('请输入账号名称');
          return;
        }
        if (contentControllerTwo.text.isEmpty) {
          EasyToast.show('请输入密码');
          return;
        }
        Get.find<LoginRegisterController>().postRegister(
            contentController.text.trim(), contentControllerTwo.text.trim());
        break;
      case 3:
        setState(() {
          _isRegistVisible = !_isRegistVisible;
          title = _isRegistVisible ? 'Hi，\n注册后更精彩' : 'Hi，\n登录后更精彩';
          tipsTextOne = _isRegistVisible ? '已有账号?' : '没有账号?';
          tipsTextTwo = _isRegistVisible ? '去登录' : '去注册';
        });
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.only(left: 14.w, top: 70.w, right: 14.w),
        width: double.maxFinite,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 30.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Padding(padding: EdgeInsets.only(top: 40.w)),
            TextField(
              controller: contentController,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.sp,
              ),
              decoration: InputDecoration(
                hintText: '请输入账号名称',
                // helperText: '账号无法修改，建议使用手机号/邮箱等常用信息',
                hintStyle: TextStyle(
                  color: Colors.white60,
                  fontSize: 14.sp,
                ),
                helperStyle: TextStyle(
                  color: Colors.white60,
                  fontSize: 11.sp,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4.r),
                  borderSide: const BorderSide(
                    style: BorderStyle.none,
                  ),
                ),
                filled: true,
                fillColor: COLOR.hexColor('#1c182d'),
                border: const UnderlineInputBorder(borderSide: BorderSide.none),
                counter: const SizedBox.shrink(),
              ),
            ),
            Padding(padding: EdgeInsets.only(top: 10.w)),
            Text(
              "账号无法修改，建议使用手机号/邮箱等常用信息",
              style: TextStyle(
                fontSize: 11.sp,
                color: Colors.white60,
              ),
            ),
            Padding(padding: EdgeInsets.only(top: 20.w)),
            TextField(
              controller: contentControllerTwo,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.sp,
              ),
              decoration: InputDecoration(
                hintText: '请输入密码',
                // helperText: '账号无法修改，建议使用手机号/邮箱等常用信息',
                hintStyle: TextStyle(
                  color: Colors.white60,
                  fontSize: 14.sp,
                ),
                helperStyle: TextStyle(
                  color: Colors.white60,
                  fontSize: 11.sp,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4.r),
                  borderSide: const BorderSide(
                    style: BorderStyle.none,
                  ),
                ),
                filled: true,
                fillColor: COLOR.hexColor('#1c182d'),
                border: const UnderlineInputBorder(borderSide: BorderSide.none),
                counter: const SizedBox.shrink(),
              ),
            ),
            Padding(padding: EdgeInsets.only(top: 10.w)),
            Text(
              "密码无法自主修改，建议使用常用密码",
              style: TextStyle(
                fontSize: 11.sp,
                color: Colors.white60,
              ),
            ),
            Padding(padding: EdgeInsets.only(top: 40.w)),
            Visibility(
              visible: !_isRegistVisible,
              child: InkWell(
                highlightColor: Styles.color.bgColor,
                splashColor: Styles.color.bgColor,
                onTap: () => onCLick(1),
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
                        "登录",
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Visibility(
              visible: _isRegistVisible,
              child: InkWell(
                highlightColor: Styles.color.bgColor,
                splashColor: Styles.color.bgColor,
                onTap: () => onCLick(2),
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
                        "注册",
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(padding: EdgeInsets.only(top: 10.w)),
            Align(
              alignment: Alignment.center,
              child: InkWell(
                highlightColor: Styles.color.bgColor,
                splashColor: Styles.color.bgColor,
                onTap: () => onCLick(3),
                child: Text.rich(
                  TextSpan(
                    children: <InlineSpan>[
                      TextSpan(
                          text: tipsTextOne,
                          style:
                              TextStyle(color: Colors.white, fontSize: 12.sp)),
                      TextSpan(
                          text: tipsTextTwo,
                          style: TextStyle(
                              color: COLOR.hexColor('#eb29c6'),
                              fontSize: 12.sp)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
