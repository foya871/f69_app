/*
 * @Author: wdz
 * @Date: 2025-06-19 09:27:56
 * @LastEditTime: 2025-06-21 15:17:46
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /f69_app/lib/components/announcement/notice_box.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../assets/styles.dart';
import '../../generate/app_image_path.dart';
import '../../model/announcement/announcement.dart';
import '../../utils/color.dart';
import '../../utils/context_link.dart';
import '../easy_button.dart';

class NoticeBox extends StatelessWidget {
  final AnnouncementModel model;
  final VoidCallback? dismiss;
  const NoticeBox({
    super.key,
    required this.model,
    this.dismiss,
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
            AppImagePath.ann_notice_header,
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
                                " ${model.content}",
                                TextStyle(
                                    color: COLOR.aiPrimary, fontSize: 14.w),
                              ),
                            ),
                            style:
                                TextStyle(color: Colors.black, fontSize: 13.w)),
                      ),
                    ),
                    10.w.verticalSpaceFromWidth,
                    EasyButton(
                      '我知道了',
                      backgroundColor: COLOR.aiPrimary,
                      width: 252.w,
                      height: 37.w,
                      borderRadius: BorderRadius.circular(18.5.w),
                      textStyle: kTextStyle(Colors.white,
                          fontsize: 15.w, weight: FontWeight.bold),
                      onTap: () {
                        dismiss?.call();
                      },
                    ),
                  ],
                )),
          ),
        ],
      ),
    );
  }
}
