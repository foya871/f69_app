/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:36:29
 * @LastEditTime: 2024-09-10 21:43:10
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /f69_app/lib/src/views/activity/activity.dart
 */

import 'package:f69_app/components/ad_banner/ad_banner.dart';
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/components/easy_toast.dart';

import 'package:f69_app/components/keep_alive_wrapper.dart';
import 'package:f69_app/components/no_more/no_data.dart';
import 'package:f69_app/components/no_more/no_more.dart';
import 'package:f69_app/components/short_widget/deduct_base_cell.dart';

import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/activity/activity_model.dart';
import 'package:f69_app/services/app_service.dart';
import 'package:f69_app/utils/enum.dart';

import 'package:get/get.dart';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:f69_app/utils/ad_jump.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActivityTab extends StatefulWidget {
  const ActivityTab({super.key});

  @override
  State<ActivityTab> createState() => _ActivityTab();
}

class _ActivityTab extends State<ActivityTab> {
  final int _pageSize = 10;
  final PagingController<int, ActivityModel> _pagingController =
      PagingController(firstPageKey: 1);
//拉取活动数据
  Future _useFetchActivityData(int pageKey) async {
    final activitys = await httpInstance.get<ActivityModel>(
        url: 'activity/getActivityList',
        queryMap: {'page': pageKey, 'pageSize': _pageSize},
        complete: ActivityModel.fromJson);
    final isLastPage = activitys.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(activitys);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(activitys, nextPageKey as int?);
    }
  }

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _useFetchActivityData(pageKey);
    });

    super.initState();
  }

  Widget _buildBody() {
    return KeepAliveWrapper(
      child: RefreshIndicator(
        onRefresh: () => Future.sync(
          () => _pagingController.refresh(),
        ),
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(10),
                child: AdBanner(
                  adress: AdPlaceNameEnum.INDEXBANNER,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                padding: EdgeInsets.only(left: 10.w, right: 10.w, bottom: 10.w),
                child: Obx(
                  () => DeductBaseCell(deducts: Get.find<AppService>().deducts),
                ),
              ),
            ),
            PagedSliverList(
                pagingController: _pagingController,
                builderDelegate: PagedChildBuilderDelegate<ActivityModel>(
                    noMoreItemsIndicatorBuilder: (_) {
                  return const NoMore();
                }, noItemsFoundIndicatorBuilder: (_) {
                  return const NoData();
                }, itemBuilder: (context, item, index) {
                  return Container(
                    height: 80.w,
                    clipBehavior: Clip.hardEdge,
                    margin:
                        EdgeInsets.only(bottom: 10.w, left: 10.w, right: 10.w),
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(4.w)),
                    child: GestureDetector(
                      onTap: () {
                        if (item.status == 1) {
                          EasyToast.show(
                            '活动已结束',
                          );
                        } else {
                          kAdjump(item.actUrl, item.actId);
                        }
                      },
                      child: ImageView(
                        src: item.coverPicture ?? '',
                      ),
                    ),
                  );
                }))
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            backgroundColor: COLOR.hexColor('#110e1f'),
            appBar: AppBar(
              title: const Text(
                "热门活动",
              ),
              elevation: 0,
              backgroundColor: COLOR.hexColor('#110e1f'),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(1.0),
                child: Container(
                  height: 1.0,
                  color: COLOR.hexColor('#393549'),
                ),
              ),
            ),
            body: _buildBody()));
  }
}
