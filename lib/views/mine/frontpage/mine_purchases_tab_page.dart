import 'package:f69_app/views/mine/frontpage/minepurchasespage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../assets/styles.dart';
import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../utils/color.dart';

class MinePurchasesTabPage extends StatefulWidget {
  const MinePurchasesTabPage({super.key});

  @override
  State<StatefulWidget> createState() => _MyPurchasesTabPage();
}

class _MyPurchasesTabPage extends State<MinePurchasesTabPage>
    with TickerProviderStateMixin {
  late final TabController tabController;

  final List<Tab> tabs = const [
    Tab(text: "视频"),
    Tab(text: "社区"),
    Tab(text: "游戏"),
    Tab(text: "原味"),
  ];

  @override
  void initState() {
    tabController = TabController(length: tabs.length, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "我的购买",
          style: TextStyle(fontSize: 17.w, color: Colors.white),
        ),
        backgroundColor: Styles.color.bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        bottom: PreferredSize(
            preferredSize: const Size.fromHeight(kToolbarHeight),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: Border(
                        bottom: BorderSide(color: COLOR.hexColor("#4d393549"))),
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TabBar(
                    controller: tabController,
                    tabAlignment: TabAlignment.center,
                    tabs: tabs.map((v) => v).toList(),
                    labelStyle: TextStyle(
                      color: COLOR.hexColor("#eb29c6"),
                      fontSize: 16.w,
                      fontWeight: FontWeight.bold,
                    ),
                    unselectedLabelStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 15.w,
                    ),
                    isScrollable: true,
                    dividerHeight: 0,
                    indicator: EasyFixedIndicator(
                      color: COLOR.hexColor("#eb29c6"),
                      width: 30.w,
                      height: 3.w,
                    ),
                    indicatorPadding: EdgeInsets.only(bottom: 10.w),
                    indicatorWeight: 1,
                    labelPadding: EdgeInsets.only(left: 10.w, right: 30.w),
                  ),
                ),
              ],
            )),
      ),
      body: TabBarView(
          controller: tabController,
          children: tabs.asMap().entries.map((value) {
            return MinePurchasesPage(index: value.key);
          }).toList()),
    );
  }
}
