/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-20 11:09:05
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-20 21:02:07
 * @FilePath: /f69_app/lib/src/modules/search/search_video_result.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:f69_app/components/no_more/no_data.dart';
import 'package:f69_app/components/no_more/no_more.dart';
import 'package:f69_app/components/short_widget/video_base_cell.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/search/search_res_model.dart';
import 'package:f69_app/model/video_base_model.dart';
import 'package:f69_app/views/search/search_controller.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class SearchVideoResult extends StatefulWidget {
  final int searchType;
  const SearchVideoResult({super.key, required this.searchType});

  @override
  State<SearchVideoResult> createState() => _StarListData();
}

class _StarListData extends State<SearchVideoResult> {
  final _pageSize = 20;
  final PagingController<int, VideoBaseModel> _pagingController =
      PagingController(firstPageKey: 1);
  final searchvc = Get.find<SearchPageController>();
  Future _initListData(int pageKey) async {
    final videos = await httpInstance.get<SearchResModel>(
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
        videos.videoNum ?? 0,
        videos.videoTagNum ?? 0,
        videos.creatorNum ?? 0,
        videos.producerNum ?? 0
      ]);
    }
    final isLastPage = videos.videoList.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(videos.videoList);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(videos.videoList, nextPageKey as int?);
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
      child: PagedGridView(
        showNewPageProgressIndicatorAsGridChild: false,
        showNewPageErrorIndicatorAsGridChild: false,
        showNoMoreItemsIndicatorAsGridChild: false,
        padding: EdgeInsets.all(10.w),
        pagingController: _pagingController,
        builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
            noMoreItemsIndicatorBuilder: (_) {
          return const NoMore();
        }, noItemsFoundIndicatorBuilder: (_) {
          return const NoData();
        }, itemBuilder: (context, value, index) {
          return VideoBaseCell.small(video: value);
        }),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisSpacing: 12.w,
            crossAxisSpacing: 6.w,
            crossAxisCount: 2,
            childAspectRatio: 167 / 122),
      ),
    );
  }
}
