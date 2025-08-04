/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-20 19:17:36
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-21 14:47:51
 * @FilePath: /f69_app/lib/views/videotag/video_tag.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/tag/classify_tags_model.dart';
import 'package:f69_app/routes/routes.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class VideoTag extends StatefulWidget {
  const VideoTag({super.key});

  @override
  State<VideoTag> createState() => _VideoTag();
}

class _VideoTag extends State<VideoTag> {
  List<String> tags = [];

  List<ClassifyTagsModel> _classifyTags = [];
  Future initdata() async {
    final alltags = await httpInstance.get(url: '/video/tagsList');
    final all = ClassifyTagsModel.fromJson({
      "classifyId": 0,
      "classifyTitle": "全部",
      'tags': alltags['data'] ?? []
    });
    final classifyTags = await httpInstance.get<ClassifyTagsModel>(
        url: '/video/hierarchyTagList', complete: ClassifyTagsModel.fromJson);
    _classifyTags = [all, ...classifyTags];
    setState(() {});
  }

  @override
  void initState() {
    initdata();
    super.initState();
  }

  final _classifuIds = [];

  Widget TagClassifyItem(ClassifyTagsModel v) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${v.classifyTitle}',
                style: TextStyle(
                    fontSize: 15.w,
                    fontWeight: FontWeight.w600,
                    color: Colors.white),
              ),
            ),
            GestureDetector(
              onTap: () {
                if (_classifuIds.contains(v.classifyId)) {
                  _classifuIds.remove(v.classifyId);
                } else {
                  _classifuIds.add(v.classifyId);
                }
                setState(() {});
              },
              child: Row(
                children: [
                  Text(!_classifuIds.contains(v.classifyId) ? '收起' : '展开',
                      style: TextStyle(color: Colors.white, fontSize: 12.w)),
                  Padding(padding: EdgeInsets.only(right: 4.w)),
                  _classifuIds.contains(v.classifyId)
                      ? Image.asset(
                          AppImagePath.search_ic_tag_zk,
                          width: 9.w,
                          height: 5.w,
                        )
                      : Image.asset(
                          AppImagePath.search_ic_tag_sq,
                          width: 9.w,
                          height: 5.w,
                        )
                ],
              ),
            )
          ],
        ),
        Padding(padding: EdgeInsets.only(bottom: 12.w)),
        Offstage(
          offstage: _classifuIds.contains(v.classifyId),
          child: Wrap(
            spacing: 9.w, // 主轴(水平)方向间距
            runSpacing: 14.w,
            alignment: WrapAlignment.start,
            runAlignment: WrapAlignment.start,
            children: v.tags != null
                ? v.tags!
                    .map((tag) => GestureDetector(
                          onTap: () {
                            if (tags.contains(tag.tagsTitle)) {
                              tags.remove(tag.tagsTitle);
                            } else {
                              tags.add(tag.tagsTitle!);
                            }
                            setState(() {});
                          },
                          child: Container(
                            width: 78.w,
                            height: 36.w,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                color: tags.contains(tag.tagsTitle)
                                    ? COLOR.hexColor('#eb29c6')
                                    : COLOR.hexColor('#1c182d'),
                                borderRadius: BorderRadius.circular(16.w)),

                            child: Text(
                              '${tag.tagsTitle}',
                              style: TextStyle(
                                  color: Colors.white, fontSize: 13.w),
                            ),
                            // ),
                          ),
                        ))
                    .toList()
                : [],
          ),
        ),
        Padding(padding: EdgeInsets.only(bottom: 10.w))
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: COLOR.hexColor('#110e1f'),
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.white),
          leading: IconButton(
            iconSize: 20.w,
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            "标签分类",
            style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 17.w),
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
        body: Flex(
          direction: Axis.vertical,
          children: [
            Expanded(
                child: SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.all(10.w),
                child: Column(
                  children:
                      _classifyTags.map((v) => TagClassifyItem(v)).toList(),
                ),
              ),
            )),
            SizedBox(
              width: 340.w,
              height: 75.w,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                      onPressed: () {
                        tags.clear();
                        setState(() {});
                      },
                      style: ElevatedButton.styleFrom(
                          minimumSize: Size(160.w, 40.w),
                          backgroundColor: COLOR.hexColor('#1c182d')),
                      child: Text(
                        '重置',
                        style: TextStyle(color: Colors.white, fontSize: 13.w),
                      )),
                  ElevatedButton(
                      onPressed: () {
                        if (tags.isEmpty) return;
                        Get.toNamed(Routes.tagvideos, arguments: tags);
                      },
                      style: ElevatedButton.styleFrom(
                          minimumSize: Size(160.w, 40.w),
                          backgroundColor: COLOR.hexColor('#eb29c6')),
                      child: Text(
                        tags.isNotEmpty ? '确定(${tags.length})' : '确定',
                        style: TextStyle(color: Colors.white, fontSize: 13.w),
                      ))
                ],
              ),
            )
          ],
        ));
  }
}
