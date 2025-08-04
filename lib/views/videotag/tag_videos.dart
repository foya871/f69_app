/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-27 19:35:07
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-09-02 21:26:46
 * @FilePath: /f69_app/lib/src/modules/videotag/tag_videos.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/components/no_more/no_data.dart';
import 'package:f69_app/components/no_more/no_more.dart';
import 'package:f69_app/components/short_widget/tag_video_cell.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/video_base_model.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class TagVideos extends StatefulWidget {
  const TagVideos({super.key});

  @override
  State<TagVideos> createState() => _TagVideos();
}

class _TagVideos extends State<TagVideos> {
  var tags;

  final _pageSize = 20;
  final PagingController<int, VideoBaseModel> _pagingController =
      PagingController(firstPageKey: 1);

  Future _initListData(int pageKey) async {
    final videos = await httpInstance.post<VideoBaseModel>(
        url: 'video/getVideosByTags',
        body: {
          'pageSize': _pageSize,
          'tagsTitles': tags,
          'page': pageKey,
        },
        complete: VideoBaseModel.fromJson);

    final isLastPage = videos.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(videos);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(videos, nextPageKey as int?);
    }
  }

  @override
  void initState() {
    tags = Get.arguments;
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.hexColor('#110e1f'),
      appBar: AppBar(
        title: Text(
          "#${tags[0]} ${tags.length > 1 ? '等标签' : ''}",
        ),
        backgroundColor: COLOR.hexColor('#110e1f'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            height: 1.0,
            color: COLOR.hexColor('#393549'),
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () => Future.sync(
          () => _pagingController.refresh(),
        ),
        child: PagedListView<int, VideoBaseModel>(
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
            noMoreItemsIndicatorBuilder: (_) {
              return const NoMore();
            },
            noItemsFoundIndicatorBuilder: (_) {
              return const NoData();
            },
            itemBuilder: (context, item, index) => Container(
              margin: EdgeInsets.only(
                  top: 10.w, left: 10.w, right: 10.w, bottom: 6.w),
              child: TagVideoCell(
                video: item,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
