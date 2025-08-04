import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/modules/game_list_by_collection_wrap/game_list_by_collection_wrap.dart';
import 'package:f69_app/modules/product_list/product_list.dart';
import 'package:f69_app/modules/resource_list_by_classify_wrap/resource_list_by_classify_wrap.dart';
import 'package:f69_app/providers/resource/resource_tabs.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/ad_jump.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/views/community/views/community_page.dart';
import 'package:f69_app/views/products/product_orders_page.dart';
import 'package:f69_app/views/resource_search/resource_search_enter_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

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

class ResourceTab extends ConsumerStatefulWidget {
  const ResourceTab({super.key});

  @override
  ConsumerState<ResourceTab> createState() => _ResourceTabState();
}

class _ResourceTabState extends ConsumerState<ResourceTab>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  final _menuDialogTag = 'resource_menu_dialog';

  @override
  void initState() {
    super.initState();
    final length = ref.read(resourceTabsProvider).length;

    tabController = TabController(length: length, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  void handleMenuTap2Service() {
    kOnLineService();
  }

  void handleMenuTap2ProductOrders() {
    Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) {
      return const ProductOrdersViewPage();
    }));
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

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      floating: true,
      pinned: false,
      backgroundColor: COLOR.hexColor('#110e1f'),
      automaticallyImplyLeading: false,
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,
        background: Container(
            decoration: BoxDecoration(
                border: Border(
              bottom: BorderSide(color: COLOR.hexColor('#393549'), width: 1.0),
            )),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 7.w, horizontal: 10.w),
              child: Row(
                children: [
                  Expanded(
                      child: GestureDetector(
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (BuildContext context) {
                        return const ResourceSearchEnterPage();
                      }));
                    },
                    child: Container(
                      decoration: const BoxDecoration(
                          color: Color.fromRGBO(255, 255, 255, 0.1),
                          borderRadius: BorderRadius.all(Radius.circular(18))),
                      padding:
                          EdgeInsets.symmetric(vertical: 7.w, horizontal: 20.w),
                      child: Text(
                        '输入搜索内容',
                        style: TextStyle(fontSize: 13.sp, color: Colors.white),
                      ),
                    ),
                  )),
                  // SizedBox(
                  //   width: 14.w,
                  // ),
                  // IconButton(
                  //   onPressed: () {
                  //     SmartDialog.show(
                  //       builder: (_) => ResourceMenuView(
                  //         tag: _menuDialogTag,
                  //         onTap2ProductOrders: handleMenuTap2ProductOrders,
                  //         onTap2Service: handleMenuTap2Service,
                  //       ),
                  //       alignment: Alignment.bottomCenter,
                  //       tag: _menuDialogTag,
                  //     );
                  //   },
                  //   icon: const Icon(
                  //     Icons.more_horiz_rounded,
                  //   ),
                  //   color: Colors.white,
                  //   iconSize: 20.2.w,
                  // )
                ],
              ),
            )),
      ),
    );
  }

  Widget _buildProductModule() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      child: const ProductListView(),
    );
  }

  Widget _buildGameModule() {
    return const GameListByCollectionWrapView();
  }

  Widget _buildResourceModule() {
    return const ResourceListByClassifyWrapView();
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
        case "社区":
          return CommunityPage();
        default:
          return Container();
      }
    }).toList();

    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromRGBO(17, 14, 31, 1.0),
        body: Stack(
          children: [
            CustomScrollView(
              primary: true,
              slivers: <Widget>[
                _buildSliverAppBar(context),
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
            ),
            Positioned(
              right: 10.w,
              bottom: 44.w,
              child: ImageView(
                      src: AppImagePath.resource_icon_resource_release_button,
                      width: 44.w,
                      height: 44.w)
                  .onTap(() {
                Get.toNamed(Routes.resourceReleasePage);
              }),
            )
          ],
        ),
      ),
    );
  }
}
