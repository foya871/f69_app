/*
 * @Author: wangdazhuang
 * @Date: 2024-08-28 10:01:00
 * @LastEditTime: 2024-09-21 11:05:30
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/views/personmain/blogger_video_list.dart
 */
import 'package:easy_refresh/easy_refresh.dart';
import 'package:f69_app/components/grid_view/heighted_grid_view.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../components/short_widget/video_base_cell.dart';
import '../../model/video_base_model.dart';

class BloggerVideoListWidget extends StatefulWidget {
  final int type;
  final int userId;
  const BloggerVideoListWidget(
      {super.key, required this.type, required this.userId});

  @override
  State<StatefulWidget> createState() {
    return BloggerVideoListState();
  }
}

class BloggerVideoListState extends State<BloggerVideoListWidget> {
  int _page = 1;
  final int _pageSize = 20;
  List<VideoBaseModel> _arr = [];
  final refreshController = EasyRefreshController();
  Future<IndicatorResult> onRefresh() async {
    _page = 1;
    try {
      final items = await httpInstance.get(
          url: 'video/queryPersonVideoByType',
          queryMap: {
            "page": _page,
            "pageSize": _pageSize,
            "sortType": widget.type,
            "userId": widget.userId,
            "masterWork": false,
          },
          complete: VideoBaseModel.fromJson);
      if (items is List<VideoBaseModel> == false) {
        return IndicatorResult.fail;
      }
      _arr = items;
      if (mounted) {
        setState(() {});
      }
      return IndicatorResult.success;
    } catch (_) {
      return IndicatorResult.fail;
    }
  }

  Future<IndicatorResult> onLoadMore() async {
    _page = _page + 1;
    try {
      final items = await httpInstance.get(
          url: 'video/queryPersonVideoByType',
          queryMap: {
            "page": _page,
            "pageSize": _pageSize,
            "sortType": widget.type,
            "userId": widget.userId,
            "masterWork": false,
          },
          complete: VideoBaseModel.fromJson);
      if (items is List<VideoBaseModel> == false) {
        return IndicatorResult.fail;
      }
      _arr.addAll(items);
      if (mounted) {
        setState(() {});
      }
      if (items.isEmpty) {
        return IndicatorResult.noMore;
      }
      return IndicatorResult.success;
    } catch (_) {
      return IndicatorResult.fail;
    }
  }

  @override
  void dispose() {
    refreshController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    onRefresh();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return EasyRefresh.builder(
      onRefresh: onRefresh,
      onLoad: onLoadMore,
      controller: refreshController,
      childBuilder: (context, physics) => CustomScrollView(
        physics: physics,
        key: PageStorageKey<String>(widget.type.toString()),
        slivers: <Widget>[
          SliverOverlapInjector(
            handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(10),
            sliver: HeightedGridView.sliver(
              crossAxisCount: 2,
              itemCount: _arr.length,
              itemBuilder: (_, index) {
                return VideoBaseCell(
                  video: _arr[index],
                  width: 167.w,
                  imageHeight: 96.w,
                );
              },
              rowSepratorBuilder: (context, index) => SizedBox(height: 4.w),
            ),
          ),
        ],
      ),
    );
  }
}
