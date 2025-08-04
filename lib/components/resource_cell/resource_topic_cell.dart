import 'package:f69_app/model/resource/resource_topic_model.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/views/resource/resource_release_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResourceTopicCell extends StatelessWidget {
  const ResourceTopicCell(
      {super.key, required this.data, required this.controller});

  final ResourceTopicModel data;
  final ResourceReleaseController controller;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      children: <Widget>[
        Container(
          padding:
              EdgeInsets.only(top: 6.w, bottom: 6.w, left: 12.w, right: 12.w),
          margin: EdgeInsets.only(right: 8.w, bottom: 8.w),
          decoration: BoxDecoration(
            color: data.selected == true
                ? COLOR.hexColor("#eb29c6")
                : COLOR.hexColor("#1c182d"),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '${data.name}',
            style: TextStyle(
              color: Colors.white,
              fontSize: 13.w,
            ),
          ),
        ),
      ],
    );
  }
}
