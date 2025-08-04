import 'package:f69_app/components/ad_banner/text_ad.dart';
import 'package:f69_app/components/ad_banner/universal_banner.dart';
import 'package:f69_app/components/keep_alive_wrapper.dart';
import 'package:f69_app/components/no_more/no_data.dart';
import 'package:f69_app/components/no_more/no_more.dart';
import 'package:f69_app/http/api/api.dart';
import 'package:f69_app/model/community/community_model.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:f69_app/utils/initAdvertisementInfo.dart';
import 'package:f69_app/views/community/views/community_cell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class CommunityListPage extends StatefulWidget {
  const CommunityListPage({
    super.key,
    required this.dataType,
    this.loadType,
    this.userId,
    this.topic,
    required this.tabController,
  });

  final int dataType;
  final int? loadType;
  final int? userId;
  final String? topic;
  final TabController tabController;

  @override
  State createState() => _CommunityListPageState();
}

class _CommunityListPageState extends State<CommunityListPage>
    with AutomaticKeepAliveClientMixin {
  final _pageSize = 40;
  final PagingController<int, CommunityModel> _pagingController =
      PagingController(firstPageKey: 1);
  final intervalNum =
      initRuleIntervalNum(AdPlaceNameEnum.COMMUNITY_WORD_INSERT);
  final intervalNum1 = initRuleIntervalNum(AdPlaceNameEnum.SEARCH_BANNER);
  bool _isFetching = false;

  @override
  void initState() {
    super.initState();
    widget.tabController.addListener(_handleTabChange);
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
  }

  @override
  void dispose() {
    widget.tabController.removeListener(_handleTabChange);
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  /// 监听 Tab 变化，只有当前页面才允许刷新
  void _handleTabChange() {
    if (!mounted) return;

    if (widget.tabController.index == widget.dataType - 1) {
      _pagingController.refresh();
    }
  }

  Future<void> _initListData(int pageKey) async {
    if (!mounted || _isFetching) return;
    _isFetching = true;

    try {
      List<CommunityModel>? result = await Api.getDynamicList(
        loadType: widget.loadType ?? 0,
        page: pageKey,
        pageSize: _pageSize,
      );

      result ??= [];
      final isLastPage = result.length < _pageSize;

      if (isLastPage) {
        _pagingController.appendLastPage(result);
      } else {
        _pagingController.appendPage(result, pageKey + 1);
      }
    } catch (e) {
      _pagingController.error = e;
    } finally {
      _isFetching = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return KeepAliveWrapper(
        child: RefreshIndicator(
      onRefresh: () async {
        if (widget.tabController.index == widget.dataType - 1) {
          _pagingController.refresh();
        }
      },
      child: PagedListView<int, CommunityModel>(
        pagingController: _pagingController,
        padding: EdgeInsets.only(top: 0.w),
        addAutomaticKeepAlives: true,
        builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) {
            if (index > 0 &&
                intervalNum > 0 &&
                (index + 1) % intervalNum == 0) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommunityCell(data: item),
                  const TextAd(
                    adress: AdPlaceNameEnum.COMMUNITY_WORD_INSERT,
                  ).marginOnly(left: 10.w, right: 10.w, bottom: 10.w),
                  Divider(height: 2.w, color: COLOR.color_1c182d),
                  Padding(padding: EdgeInsets.only(bottom: 10.w))
                ],
              );
            }
            if (index > 0 &&
                intervalNum1 > 0 &&
                (index + 1) % intervalNum1 == 0) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommunityCell(data: item),
                  const UniversalBanner(
                    adress: AdPlaceNameEnum.SEARCH_BANNER,
                  ).marginOnly(left: 10.w, right: 10.w, bottom: 10.w),
                ],
              );
            }
            return CommunityCell(data: item);
          },
        ),
      ),
    ));
  }
}
