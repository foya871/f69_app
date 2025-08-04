/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-21 14:23:46
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-09-11 14:54:46
 * @FilePath: /f69_app/lib/src/modules/search/starlist/star_list_data.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:f69_app/components/keep_alive_wrapper.dart';
import 'package:f69_app/components/no_more/no_data.dart';
import 'package:f69_app/components/no_more/no_more.dart';

import 'package:f69_app/components/star_cell/star_cell.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/blogger/blogger_models.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:f69_app/views/search/coms/country_controller.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class StarListData extends StatefulWidget {
  final dynamic type;
  final UserUpType upType;
  const StarListData({super.key, required this.type, required this.upType});

  @override
  State<StarListData> createState() => _StarListData();
}

class _StarListData extends State<StarListData> {
  static const _pageSize = 15;
  final PagingController<int, BloggerModel> _pagingController =
      PagingController(firstPageKey: 1);
  final starListvc = Get.put<CountryController>(CountryController());

  Future _initListData(int pageKey) async {
    final bloggers = await httpInstance.get<BloggerModel>(
        url: '/blogger/list',
        queryMap: {
          'pageSize': _pageSize,
          'sortType': widget.type,
          'upType': widget.upType,
          'page': pageKey,
          ...starListvc.params,
          'gender': starListvc.params['gender'] == 0
              ? null
              : starListvc.params['gender']
        },
        complete: BloggerModel.fromJson);
    final isLastPage = bloggers.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(bloggers);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(bloggers, nextPageKey as int?);
    }
  }

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    ever(starListvc.params, (v) {
      _pagingController.refresh();
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: RefreshIndicator(
        onRefresh: () => Future.sync(
          () => _pagingController.refresh(),
        ),
        child: PagedListView<int, BloggerModel>(
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<BloggerModel>(
            noMoreItemsIndicatorBuilder: (_) {
              return const NoMore();
            },
            noItemsFoundIndicatorBuilder: (_) {
              return const NoData();
            },
            itemBuilder: (context, item, index) => Container(
              height: 54.w,
              margin: EdgeInsets.only(
                  top: 10.w, left: 10.w, right: 10.w, bottom: 6.w),
              child: StarCell(blogger: item),
            ),
          ),
        ),
      ),
    );
  }
}
