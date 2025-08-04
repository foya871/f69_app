import 'package:f69_app/views/search/search_controller.dart';

import 'package:f69_app/routes/routes.dart';

import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchHistory extends StatefulWidget {
  const SearchHistory({
    super.key,
  });

  @override
  State<SearchHistory> createState() => _SearchHistory();
}

class _SearchHistory extends State<SearchHistory> {
  final searchvc = Get.find<SearchPageController>();

  void handleClear() {
    searchvc.clearHistory();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Flex(
          direction: Axis.horizontal,
          children: [
            Expanded(
                child: Text(
              '历史记录',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.w,
                  fontWeight: FontWeight.w600),
            )),
            GestureDetector(
              onTap: handleClear,
              child: Text(
                '清除',
                style: TextStyle(color: Colors.white, fontSize: 13.w),
              ),
            )
          ],
        ),
        Padding(padding: EdgeInsets.only(bottom: 10.w)),
        Obx(() {
          return Wrap(
            spacing: 8.w,
            runSpacing: 10.w,
            alignment: WrapAlignment.start,
            children: searchvc.history
                .map((e) => GestureDetector(
                      onTap: () {
                        searchvc.addHistory(e);
                        Get.toNamed(Routes.searchresult, arguments: e);
                      },
                      child: Container(
                        height: 30.w,
                        padding: EdgeInsets.symmetric(
                            horizontal: 14.w, vertical: 6.w),
                        decoration: BoxDecoration(
                            color: COLOR.hexColor('#1c182d'),
                            borderRadius: BorderRadius.circular(15.w)),
                        child: Text(
                          e,
                          style: TextStyle(color: Colors.white, fontSize: 13.w),
                        ),
                      ),
                    ))
                .toList(),
          );
        })
      ],
    );
  }
}
