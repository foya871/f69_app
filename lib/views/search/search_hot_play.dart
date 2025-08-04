/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-12-26 09:14:44
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-26 09:32:45
 * @FilePath: /f69_app/lib/src/views/search/search_hot_play.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/components/safe_state.dart';
import 'package:f69_app/components/short_widget/video_base_cell.dart';
import 'package:f69_app/http/api/api.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/video_base_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchHotPlay extends StatefulWidget {
  const SearchHotPlay({super.key});

  @override
  State<StatefulWidget> createState() => _SearchHotPlay();
}

class _SearchHotPlay extends SafeState<SearchHotPlay> {
  List<VideoBaseModel> videos = [];
  Future initdata() async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: '/video/queryVideos',
        queryMap: {
          'page': 1,
          'pageSize': 12,
        },
        complete: VideoBaseModel.fromJson,
      );
      if (resp != null) {
        setState(() {
          videos = resp;
        });
      }
    } catch (e) {
      //ignore
    }
  }

  @override
  void initState() {
    initdata();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (videos.isEmpty) return const SizedBox.shrink();
    return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: videos.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisSpacing: 12.w,
            crossAxisSpacing: 6.w,
            crossAxisCount: 2,
            childAspectRatio: 167 / 122),
        itemBuilder: (context, idx) {
          return VideoBaseCell.small(video: videos[idx]);
        });
  }
}
