/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-12-20 19:40:23
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2025-01-13 14:07:34
 * @FilePath: /f69_app/lib/src/components/bottom_float_ad/bottom_float_ad.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/utils/ad_jump.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/utils/initAdvertisementInfo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../generate/app_image_path.dart';

class BottomFloatAd extends StatefulWidget {
  const BottomFloatAd({super.key});

  @override
  State<StatefulWidget> createState() => _BottomFloatAd();
}

class _BottomFloatAd extends State<BottomFloatAd> {
  final ad = initWeightAdvertisementInfo(AdPlaceNameEnum.BOTTOM_HORIZON);
  final ad1 = initWeightAdvertisementInfo(AdPlaceNameEnum.CORNER_LEVITATE);

  ValueNotifier<bool> squareAd = ValueNotifier(true);
  ValueNotifier<bool> rectangleAd = ValueNotifier(true);

  @override
  void initState() {
    if (ad == null) {
      squareAd.value = false;
    }
    if (ad1 == null) {
      squareAd.value = false;
    }
    super.initState();
  }

  Widget buildSquareAd() {
    return ValueListenableBuilder(
        valueListenable: squareAd,
        builder: (context, value, child) {
          return value
              ? Stack(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(),
                        SizedBox(
                          height: 8.w,
                        ),
                        Container(
                          width: 80.w,
                          margin: EdgeInsets.only(right: 10.w, bottom: 25.w),
                          height: 80.w,
                          child: ImageView(
                            src: ad1!.adImage ?? '',
                            fit: BoxFit.fill,
                          ),
                        ).onTap(() {
                          //跳转
                          kAdjump(ad1, ad1!.adId);
                        })
                      ],
                    ),
                    Positioned(
                        right: 0,
                        child: Image.asset(
                          AppImagePath.race_ic_close,
                          width: 16.w,
                        ).onOpaqueTap(() {
                          squareAd.value = false;
                        }))
                  ],
                )
              : const SizedBox.shrink();
        });
  }

  Widget buildRectangleAd() {
    return ValueListenableBuilder(
        valueListenable: rectangleAd,
        builder: (context, value, child) {
          return value
              ? Stack(
                  children: [
                    Column(
                      children: [
                        Container(),
                        SizedBox(
                          height: 8.w,
                        ),
                        Container(
                          width: 340.w,
                          alignment: Alignment.centerLeft,
                          margin: EdgeInsets.symmetric(horizontal: 10.w),
                          height: 40.w,
                          decoration: BoxDecoration(
                              color: const Color.fromRGBO(0, 0, 0, 0.7),
                              borderRadius: BorderRadius.circular(4.w)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: 7.w,
                              ),
                              Container(
                                clipBehavior: Clip.hardEdge,
                                width: 36.w,
                                height: 36.w,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4.w)),
                                child: ImageView(
                                  src: ad!.adImage ?? '',
                                  fit: BoxFit.fill,
                                ),
                              ),
                              SizedBox(
                                width: 8.w,
                              ),
                              Expanded(
                                  child: Text(
                                '${ad!.adName}',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 12.w),
                              )),
                              Image.asset(
                                AppImagePath.race_ic_lq,
                                width: 58.w,
                              ),
                              SizedBox(
                                width: 12.w,
                              )
                            ],
                          ),
                        ).onOpaqueTap(() {
                          kAdjump(ad, ad!.adId);
                        })
                      ],
                    ),
                    Positioned(
                        right: 0,
                        child: Image.asset(
                          AppImagePath.race_ic_close,
                          width: 16.w,
                        ).onTap(() {
                          rectangleAd.value = false;
                        }))
                  ],
                )
              : const SizedBox.shrink();
        });
  }

  @override
  Widget build(BuildContext context) {
    return ad == null
        ? const SizedBox.shrink()
        : SizedBox(
            width: 360.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (ad1 != null) buildSquareAd(),
                if (ad != null) buildRectangleAd()
              ],
            ),
          );
  }
}
