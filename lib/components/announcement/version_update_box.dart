/*
 * @Author: wdz
 * @Date: 2025-06-19 09:27:56
 * @LastEditTime: 2025-06-21 15:16:28
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/components/announcement/version_update_box.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../assets/styles.dart';
import '../../generate/app_image_path.dart';
import '../../model/announcement/app_update.dart';
import '../../utils/ad_jump.dart';
import '../../utils/color.dart';
import '../../utils/context_link.dart';
import '../easy_button.dart';

class VersionUpdateBox extends StatelessWidget {
  final AppUpdateModel model;
  final VoidCallback? dismiss;
  final String? androidApkURL;
  const VersionUpdateBox({
    super.key,
    required this.model,
    this.dismiss,
    this.androidApkURL,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300.w,
      height: 370.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            AppImagePath.ann_update_header,
            width: 300.w,
            height: 100.w,
            fit: BoxFit.fill,
          ),
          Expanded(
            child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.w),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(10.w),
                      bottomRight: Radius.circular(10.w),
                    )),
                child: Column(
                  children: [
                    15.verticalSpaceFromWidth,
                    Expanded(
                      child: SingleChildScrollView(
                        child: Text.rich(
                            TextSpan(
                              children: contextLink(
                                " ${model.info}",
                                TextStyle(
                                    color: COLOR.aiPrimary, fontSize: 14.w),
                              ),
                            ),
                            style:
                                TextStyle(color: Colors.black, fontSize: 13.w)),
                      ),
                    ),
                    10.w.verticalSpaceFromWidth,
                    SizedBox(
                      width: 252.w,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (model.isForceUpdate == false)
                            EasyButton(
                              '取消',
                              backgroundColor: COLOR.transparent,
                              width: 120.w,
                              height: 37.w,
                              borderColor: COLOR.aiPrimary,
                              borderWidth: 1.0,
                              borderRadius: BorderRadius.circular(18.5.w),
                              textStyle: kTextStyle(COLOR.aiPrimary,
                                  fontsize: 15.w, weight: FontWeight.bold),
                              onTap: () => dismiss?.call(),
                            ),
                          EasyButton(
                            '立即升级',
                            backgroundColor: COLOR.aiPrimary,
                            width: model.isForceUpdate == false ? 120.w : 252.w,
                            height: 37.w,
                            borderRadius: BorderRadius.circular(18.5.w),
                            textStyle: kTextStyle(Colors.white,
                                fontsize: 15.w, weight: FontWeight.bold),
                            onTap: () {
                              if (androidApkURL != null) {
                                ///
                                jumpExternalAddress(androidApkURL!, null);
                              } else {
                                ///
                                jumpExternalAddress(model.link ?? '', null);
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                )),
          ),
        ],
      ),
    );
  }
}
