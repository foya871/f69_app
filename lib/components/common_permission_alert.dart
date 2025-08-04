/*
 * @Author: wangdazhuang
 * @Date: 2024-08-20 20:40:14
 * @LastEditTime: 2024-10-31 20:00:48
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/components/common_permission_alert.dart
 */
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// context 上下文
/// title 标题
/// desc 描述
/// okAction 点击确定按钮的事件回掉
///
// ignore: non_constant_identifier_names
void permission_alert(BuildContext context,
    {String? title, String? desc, String? oktitle, Function()? okAction}) {
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        child: Container(
          width: 286.w,
          height: 157.w,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(padding: EdgeInsets.only(top: 20.w)),
              Text(
                title ?? "温馨提示",
                style: TextStyle(
                    color: COLOR.hexColor("#333"),
                    fontWeight: FontWeight.bold,
                    fontSize: 15.sp),
              ),
              Padding(padding: EdgeInsets.only(top: 8.w)),
              Text(
                desc ?? "您还不是会员不能评价",
                style:
                    TextStyle(color: COLOR.hexColor("#666"), fontSize: 14.sp),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(27.w, 18.w, 27.w, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        alignment: Alignment.center,
                        width: 106.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: COLOR.hexColor("#eee"),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "取消",
                          style: TextStyle(
                              color: COLOR.hexColor("#666"),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                        //自定义事件
                        if (okAction != null) {
                          okAction();
                        }
                      },
                      child: Container(
                        alignment: Alignment.center,
                        width: 106.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: COLOR.hexColor("#eb29c6"),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          oktitle ?? "充值会员",
                          style: TextStyle(
                              color: COLOR.hexColor("#fff"),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      );
    },
  );
}
