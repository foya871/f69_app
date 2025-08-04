import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/http/api/api.dart';
import 'package:f69_app/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../assets/styles.dart';
import '../../../../../components/base_page/base_error_widget.dart';
import '../../../../../components/base_page/base_loading_widget.dart';
import '../../../../../components/safe_state.dart';
import '../../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../../model/home/home_models.dart';
import '../../../../../routes/routes.dart';
import '../../../../../utils/extension.dart';
import '../../../../home/common/base/home_search_entry.dart';
import '../../../../home/common/home_tab/home_tab_factory.dart';

part 'dark_web_home_tab.dart';
part 'main_home_tab.dart';

class _HomeTab extends StatefulWidget {
  final Future<List<HomeClassifyModel>?> Function() classifyGetter;
  const _HomeTab({required this.classifyGetter});
  @override
  State<_HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends SafeState<_HomeTab> {
  late Future<List<HomeClassifyModel>?> _classifyFuture;
  @override
  void initState() {
    super.initState();
    _resetFuture();
  }

  void _bindTabs(List<HomeClassifyModel> tabs) {
    for (final tab in tabs) {
      HomeTabFactory.bind(tab);
    }
  }

  void _resetFuture() {
    f() async {
      final tabs = await widget.classifyGetter();
      if (tabs != null) {
        _bindTabs(tabs);
      }
      return tabs;
    }

    _classifyFuture = f();
  }

  Widget _buildTabBar(List<HomeClassifyModel> homeTabs) {
    final tabs = homeTabs.map((e) => Tab(text: e.classifyTitle)).toList();
    final indicatorColor = Styles.color.primaryPink;
    final fontSize = 16.w;
    final unselectedColor = Styles.color.whiteText.withValues(alpha: .6);
    final selectedStyle = TextStyle(
        color: indicatorColor, fontSize: fontSize, fontWeight: FontWeight.w500);
    final unselectedStyle =
        TextStyle(color: unselectedColor, fontSize: fontSize);
    return TabBar(
      tabAlignment: TabAlignment.start,
      tabs: tabs,
      labelStyle: selectedStyle,
      unselectedLabelStyle: unselectedStyle,
      isScrollable: true,
      dividerHeight: 0,
      indicator: EasyFixedIndicator(
        color: indicatorColor,
        width: 18.w,
        height: 4.w,
        borderRadius: Styles.borderRadius.xs,
      ),
      indicatorPadding: EdgeInsets.only(bottom: 6.w),
      labelColor: indicatorColor,
      indicatorWeight: 1,
      labelPadding: EdgeInsets.only(right: 20.w),
    );
  }

  Widget _buildNav() => Image.asset(
        AppImagePath.images_icons_ic_tab_nav,
        width: 24.w,
        height: 24.w,
      ).onTap(() => Get.toNamed(Routes.homemenu));

  Widget _buildTabBarView(List<HomeClassifyModel> tabs) {
    final views = tabs.map((e) => HomeTabFactory.create(e).keepAlive).toList();
    return TabBarView(children: views);
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<List<HomeClassifyModel>?>(
        future: _classifyFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const BaseLoadingWidget();
          }
          if (snapshot.data == null) {
            return BaseErrorWidget(
              onTap: () {
                setState(() {
                  _resetFuture();
                });
              },
            );
          } else {
            return _buildBody(snapshot.data!);
          }
        },
      );

  Widget _buildBody(List<HomeClassifyModel> tabs) {
    final bgColor = Styles.color.bgColor;
    return SafeArea(
      child: DefaultTabController(
        length: tabs.length,
        child: Container(
          color: bgColor,
          child: Column(
            children: [
              const HomeSearchEntry().baseMarginHorizontal,
              Row(
                children: [
                  Expanded(child: _buildTabBar(tabs)),
                  SizedBox(width: 12.w),
                  _buildNav(),
                ],
              ).baseMarginHorizontal,
              Expanded(child: _buildTabBarView(tabs))
            ],
          ),
        ),
      ),
    );
  }
}
