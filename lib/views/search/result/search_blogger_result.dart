/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-27 14:02:12
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-20 21:02:22
 * @FilePath: /f69_app/lib/src/modules/search/result/search_blogger_result.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:f69_app/components/no_more/no_data.dart';
import 'package:f69_app/components/no_more/no_more.dart';
import 'package:f69_app/components/producer_cell/producer_cell.dart';

import 'package:f69_app/components/star_cell/star_cell.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/blogger/blogger_models.dart';
import 'package:f69_app/model/search/search_res_model.dart';

import 'package:f69_app/views/search/search_controller.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class SearchBloggerResult extends StatefulWidget {
  final int searchType;
  const SearchBloggerResult({super.key, required this.searchType});

  @override
  State<SearchBloggerResult> createState() => _SearchBloggerResult();
}

class _SearchBloggerResult extends State<SearchBloggerResult> {
  final _pageSize = 20;
  final PagingController<int, BloggerModel> _pagingController =
      PagingController(firstPageKey: 1);
  final searchvc = Get.find<SearchPageController>();
  Future _initListData(int pageKey) async {
    final bloggers = await httpInstance.get<SearchResModel>(
        url: 'search/keyWord',
        queryMap: {
          'pageSize': _pageSize,
          'searchType': widget.searchType,
          'searchWord': searchvc.keyWord,
          'searchButton': pageKey == 1 ? true : false,
          'page': pageKey,
        },
        complete: SearchResModel.fromJson);
    if (pageKey == 1) {
      searchvc.changeNums([
        bloggers.videoNum ?? 0,
        bloggers.videoTagNum ?? 0,
        bloggers.creatorNum ?? 0,
        bloggers.producerNum ?? 0
      ]);
    }
    final isLastPage = bloggers.bloggerList.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(bloggers.bloggerList);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(bloggers.bloggerList, nextPageKey as int?);
    }
  }

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    ever(searchvc.keyWord, (v) {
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
    return RefreshIndicator(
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
            child: widget.searchType == 3
                ? StarCell(blogger: item)
                : ProducerCell(blogger: item),
          ),
        ),
      ),
    );
  }
}
