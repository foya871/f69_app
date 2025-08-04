import 'package:f69_app/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:scan/scan.dart';

import '../../../assets/styles.dart';
import '../../../components/image_picker/easy_image_picker.dart';
import '../../../generate/app_image_path.dart';
import '../../../utils/color.dart';

class ScanPage extends StatelessWidget {
  ScanPage({super.key});

  IconData lightIcon = Icons.flash_on;
  final ScanController _controller = ScanController();

  void getResult(String result) {
    Get.back(result: result);
  }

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
        title: Text("找回账号",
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
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 13.w, vertical: 22.w),
        child: Flex(
          direction: Axis.horizontal,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                "本地二维码找回",
                style: TextStyle(fontSize: 14.sp, color: Colors.white),
              ).onTap(() => _pickImage(context)),
            ),
            Image.asset(
              AppImagePath.mine_img_mine_right,
              width: 7.w,
              height: 12.w,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage(BuildContext context) async {
    final imageFile = await EasyImagePicker.pickSingleImageGrant();
    // final bytes = await imageFile?.bytes;
    if (imageFile != null) {
      _controller.pause();
      String? result = await Scan.parse(imageFile.path);
      if (result != null) {
        getResult(result);
      }
    }
  }
}
