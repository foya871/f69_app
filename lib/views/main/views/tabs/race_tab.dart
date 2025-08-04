/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:37:13
 * @LastEditTime: 2025-01-06 18:36:01
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /f69_app/lib/src/views/main/views/tabs/race_tab.dart
 */
import 'dart:async';

import 'package:f69_app/components/base_page/base_loading_widget.dart';
import 'package:f69_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/partner_classify/partner_classify_model.dart';
import 'package:f69_app/model/race/home_domain.dart';
import 'package:f69_app/utils/ad_jump.dart';

import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/race/list_partner.dart';
import 'package:flutter/material.dart';

import 'package:f69_app/utils/color.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RaceTab extends StatefulWidget {
  const RaceTab({super.key});

  @override
  State<StatefulWidget> createState() => _RaceTab();
}

class _RaceTab extends State<RaceTab> with TickerProviderStateMixin {
  late TabController tabController;
  bool loading = true;
  List<PartnerClassifyModel> _tabs = [];
  List<HomeDomainModel> domain = [];
  ValueNotifier<String> activeDomain = ValueNotifier('');
  final currentIdx = ValueNotifier<int>(0);
  late Timer _timer;
  Future initdata() async {
    final resp = await httpInstance.get<PartnerClassifyModel>(
        url: 'sys/partner/classify', complete: PartnerClassifyModel.fromJson);
    final domains = await httpInstance.get<HomeDomainModel>(
        url: 'sys/indexDomain', complete: HomeDomainModel.fromJson);
    if (domains != null) {
      domain = domains;
      _countDown();
    }
    if (resp != null) {
      setState(() {
        _tabs = resp;
        tabController = TabController(length: _tabs.length, vsync: this);
        loading = false;
      });
    }
  }

  ///倒计时开始
  void _countDown() {
    _timer = Timer.periodic(
      const Duration(seconds: 4),
      (timer) {
        activeDomain.value = domain[currentIdx.value].domain!;
        if (currentIdx.value < domain.length - 1) {
          currentIdx.value += 1;
        } else {
          currentIdx.value = 0;
        }
      },
    );
  }

  List<String> splitDomain(String domain) {
    if (domain.contains('http')) {
      List<String> strs = domain.split('//');
      List<String> sss = [strs[1].substring(0, 1), strs[1].substring(1)];
      return sss;
    }
    return [domain];
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  void initState() {
    initdata();
    super.initState();
  }

  PreferredSizeWidget buildTabbar() {
    return PreferredSize(
      // preferredSize: Size.fromHeight(42.w),
      preferredSize: const Size.fromHeight(kToolbarHeight),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 1.0,
            color: COLOR.hexColor('#393549'),
          ),
          TabBar(
              controller: tabController,
              labelColor: COLOR.hexColor('#eb29c6'),
              unselectedLabelColor: const Color.fromRGBO(255, 255, 255, 0.7),
              indicatorColor: COLOR.hexColor('#eb29c6'),
              labelStyle: TextStyle(fontSize: 16.w),
              dividerColor: Colors.transparent,
              tabAlignment: TabAlignment.start,
              isScrollable: true,
              dividerHeight: 0.0,
              labelPadding: EdgeInsets.symmetric(horizontal: 10.w),
              indicator: EasyFixedIndicator(
                color: COLOR.hexColor('#eb29c6'),
                width: 18.w,
                height: 4.w,
              ),
              tabs: _tabs.map((v) => Tab(text: '${v.name}')).toList()),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const BaseLoadingWidget();
    return SafeArea(
      child: Scaffold(
        backgroundColor: COLOR.hexColor('#110e1f'),
        appBar: AppBar(
          elevation: 0,
          backgroundColor: COLOR.hexColor('#110e1f'),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(AppImagePath.race_ic_appname, width: 75.w),
              ValueListenableBuilder(
                  valueListenable: activeDomain,
                  builder: (context, value, child) {
                    return value.isNotEmpty
                        ? Container(
                            height: 24.w,
                            alignment: Alignment.center,
                            padding: EdgeInsets.symmetric(horizontal: 9.w),
                            decoration: BoxDecoration(
                                color: COLOR.hexColor('#eb29c6'),
                                borderRadius: BorderRadius.circular(6.w)),
                            child: RichText(
                                text: TextSpan(children: [
                              TextSpan(
                                  text: '域名 ',
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 12.w)),
                              TextSpan(
                                  text: splitDomain(value)[0],
                                  style: TextStyle(
                                      color: COLOR.hexColor('#ECFF00'),
                                      fontSize: 12.w,
                                      fontWeight: FontWeight.w600)),
                              TextSpan(
                                  text: splitDomain(value)[1],
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 12.w))
                            ]))).onTap(() {
                            kAdjump(value, 0);
                          })
                        : const SizedBox.shrink();
                  })
            ],
          ),
          bottom: buildTabbar(),
        ),
        body: TabBarView(
            controller: tabController,
            children: _tabs.map((v) {
              return ListPartner(
                type: v.type!,
                classifyPId: v.classifyPId!,
              );
            }).toList()),
      ),
    );
  }
}
