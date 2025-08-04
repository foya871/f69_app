import 'package:f69_app/modules/resource_search_app_bar/resource_search_app_bar.dart';
import 'package:f69_app/modules/resource_search_results/game_result.dart';
import 'package:f69_app/modules/resource_search_results/produt_result.dart';
import 'package:f69_app/modules/resource_search_results/resource_result.dart';
import 'package:f69_app/providers/resource/resource_search_keywords/resource_search_keywords.dart';
import 'package:f69_app/providers/resource/resource_tabs.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class _TabBarHeaderDelegate extends SliverPersistentHeaderDelegate {
  final TabBar child;

  _TabBarHeaderDelegate({required this.child});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: COLOR.hexColor('#110e1f'),
      child: child,
    );
  }

  @override
  double get maxExtent => 48;

  @override
  double get minExtent => 48;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}

class ResourceSearchResultPage extends ConsumerStatefulWidget {
  const ResourceSearchResultPage({
    super.key,
    required this.keyword,
  });

  final String keyword;

  @override
  ConsumerState<ResourceSearchResultPage> createState() =>
      _ResourceSearchResultPageState();
}

class _ResourceSearchResultPageState
    extends ConsumerState<ResourceSearchResultPage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();

    final length = ref.read(resourceTabsProvider).length;

    tabController = TabController(length: length, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(resourceSearchKeywordsViewModelProvider.notifier)
          .addOneMore(widget.keyword);
    });
  }

  Widget _buildSliverPersistentHeader() {
    final tabs = ref.read(resourceTabsProvider).map((name) {
      return Tab(
        text: name,
      );
    }).toList();

    return SliverPersistentHeader(
      pinned: true,
      // floating: true,
      delegate: _TabBarHeaderDelegate(
          child: TabBar(
        tabs: tabs,
        isScrollable: false,
        labelPadding: EdgeInsets.zero,
        indicatorPadding: EdgeInsets.zero,
        tabAlignment: TabAlignment.fill,
        indicator: const BoxDecoration(
          color: Colors.transparent,
        ),
        labelStyle: TextStyle(
          color: COLOR.hexColor('#eb29c6'),
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: TextStyle(
          color: COLOR.hexColor('#ffffff'),
          fontSize: 15,
          fontWeight: FontWeight.normal,
        ),
        dividerColor: Colors.transparent,
        controller: tabController,
      )),
    );
  }

  Widget _buildResourceModule() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      child: ResourceSearchResultView(keyword: widget.keyword),
    );
  }

  Widget _buildGameModule() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      child: GameSearchResultView(keyword: widget.keyword),
    );
  }

  Widget _buildProductModule() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      child: ProductSearchResultView(keyword: widget.keyword),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> children = ref.read(resourceTabsProvider).map((name) {
      switch (name) {
        case "资源下载":
          return _buildResourceModule();
        case "成人游戏":
          return _buildGameModule();
        case "原味内衣":
          return _buildProductModule();
        default:
          return Container();
      }
    }).toList();

    return SafeArea(
      child: Scaffold(
          appBar: const PreferredSize(
            preferredSize: Size.fromHeight(kToolbarHeight),
            child: ResourceSearchAppBar(
              isReplace: true,
            ),
          ),
          body: CustomScrollView(
            primary: true,
            slivers: <Widget>[
              _buildSliverPersistentHeader(),
              SliverFillRemaining(
                fillOverscroll: true,
                // hasScrollBody: true,
                child: TabBarView(
                  controller: tabController,
                  children: children,
                ),
              ),
            ],
          )),
    );
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }
}
