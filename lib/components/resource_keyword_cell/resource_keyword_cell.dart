import 'package:f69_app/providers/resource/resource_search_keyword/resource_search_keyword.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/views/resource_search/resource_search_result_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResourceKeywordCell extends ConsumerStatefulWidget {
  const ResourceKeywordCell({super.key, required this.keyword});

  final String keyword;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ResourceKeywordCellState();
}

class _ResourceKeywordCellState extends ConsumerState<ResourceKeywordCell> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.w),
      decoration: BoxDecoration(
        color: COLOR.hexColor('#1c182d'),
        borderRadius: BorderRadius.circular(16.w),
      ),
      child: GestureDetector(
        onTap: () {
          ref
              .read(resourceSearchKeywordViewModelProvider.notifier)
              .setKeyword(widget.keyword);

          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      ResourceSearchResultPage(keyword: widget.keyword)));
        },
        child: Text(
          widget.keyword,
          style: TextStyle(
            fontSize: 13.sp,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
