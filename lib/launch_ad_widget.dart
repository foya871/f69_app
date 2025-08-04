import 'dart:async';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/components/easy_toast.dart';
import 'package:f69_app/env/environment_service.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/model/advertisements/ad_resp_model.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/services/storage_service.dart';
import 'package:f69_app/utils/ad_jump.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/utils/initAdvertisementInfo.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LaunchAdWidget extends StatefulWidget {
  const LaunchAdWidget({super.key});
  @override
  State<StatefulWidget> createState() => _LaunchAdWidgetState();
}

class _LaunchAdWidgetState extends State<LaunchAdWidget> {
  ValueNotifier<int> curtentIndex = ValueNotifier(0);
  late Timer _timer;
  final _currentTimer = ValueNotifier<int>(5);
  List<AdvertisementInfos> _ads = List<AdvertisementInfos>.of([]);

  changeIndex(int v) => curtentIndex.value = v;

  ///默认图片组件
  Image get defaultImage => Image.asset(
        AppImagePath.icon_splash,
        width: Get.width,
        height: Get.height,
        fit: BoxFit.cover,
      );

  ///倒计时开始
  void _countDown() {
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (_currentTimer.value > 0) {
          _currentTimer.value -= 1;
        }
      },
    );
  }

  @override
  void initState() {
    _ads = initSequenceAdvertisementInfo(AdPlaceNameEnum.START);
    _countDown();
    super.initState();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  Widget _buildIndicators() {
    return Positioned(
      bottom: 25.w,
      left: 0,
      right: 0,
      height: 10.w,
      child: ValueListenableBuilder(
          valueListenable: curtentIndex,
          builder: (context, value, child) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: List<Widget>.generate(
                _ads.length,
                (index) => Container(
                  width: 7.w,
                  height: 7.w,
                  margin: EdgeInsets.symmetric(vertical: 0, horizontal: 3.w),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: index == value
                        ? Colors.white
                        : const Color.fromRGBO(0, 0, 0, 0.3),
                  ),
                ),
              ).toList(),
            );
          }),
    );
  }

  Widget _buildAds(BuildContext context) {
    if (_ads.isEmpty) {
      return Positioned.fill(child: defaultImage);
    }
    return Positioned.fill(
      child: CarouselSlider.builder(
        itemCount: _ads.length,
        itemBuilder: (context, index, pageViewIndex) {
          final ad = _ads[index];
          return ImageView(
            src: ad.adImage ?? '',
            fit: BoxFit.fill,
            defaultPlace: AppImagePath.icon_splash,
            width: Get.width,
            height: Get.height,
          ).onTap(() => kAdjump(ad.adJump, ad.adId ?? 0));
        },
        options: CarouselOptions(
          autoPlay: true,
          height: Get.height,
          enableInfiniteScroll: false,
          viewportFraction: 1,
          autoPlayInterval: const Duration(seconds: 2),
          initialPage: curtentIndex.value,
          enlargeCenterPage: false,
          onPageChanged: (index, reason) {
            changeIndex(index);
          },
        ),
      ),
    );
  }

  _jump2Home() async {
    if (_currentTimer.value == 0) {
      final hasToken = Get.find<StorageService>().token?.isNotEmpty;
      if (GetPlatform.isWeb) {
        if (hasToken == false) {
          EasyToast.show("初始化失败,请退出重试!");
          return;
        }
      } else {
        if (hasToken == false || Environment.androidiOSAPI.isEmpty) {
          EasyToast.show("初始化失败,请退出重试!");
          return;
        }
      }
      Get.offHome();
    }
  }

  Widget _buildBtn() {
    return Positioned(
      right: 12.w,
      top: kIsWeb ? 30.w : 50.w,
      child: ValueListenableBuilder(
        valueListenable: _currentTimer,
        builder: (context, value, child) {
          return Container(
            width: 70.w,
            decoration: const BoxDecoration(
              color: Color.fromRGBO(0, 0, 0, 0.7),
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            padding: EdgeInsets.only(top: 8.w, bottom: 5.w),
            alignment: Alignment.center,
            child: Text(
              _currentTimer.value > 0 ? '${_currentTimer.value}' : '跳过',
              style: const TextStyle(
                  decoration: TextDecoration.none,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: Colors.white),
              strutStyle: const StrutStyle(forceStrutHeight: true),
            ),
          ).onTap(_jump2Home);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final w = Get.width;
    final h = Get.height;
    return SizedBox(
      width: w,
      height: h,
      child: Stack(
        children: [
          // 广告
          _buildAds(context),
          //小圆点
          if (_ads.length > 1) _buildIndicators(),
          // 跳过按钮
          _buildBtn(),
        ],
      ),
    );
  }
}
