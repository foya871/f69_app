import 'package:f69_app/components/resource_keyword_cell/resource_keyword_cell.dart';
// import 'package:f69_app/src/providers/resource/resource_search_keyword/resource_search_keyword.dart';
import 'package:f69_app/providers/resource/resource_search_keywords/resource_search_keywords.dart';
// import 'package:f69_app/src/utils/color.dart';
// import 'package:f69_app/src/views/resource_search/resource_search_result_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResourceSearchHistoryView extends ConsumerStatefulWidget {
  const ResourceSearchHistoryView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ResourceSearchHistoryViewState();
}

class _ResourceSearchHistoryViewState
    extends ConsumerState<ResourceSearchHistoryView> {
  @override
  void initState() {
    super.initState();
  }

  Widget _buildClearButton() {
    return GestureDetector(
      onTap: () async {
        await ref
            .read(resourceSearchKeywordsViewModelProvider.notifier)
            .clear();
      },
      child: Text(
        '清除',
        style: TextStyle(
          fontSize: 13.sp,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Text('历史搜索',
        style: TextStyle(
            fontSize: 15.sp, fontWeight: FontWeight.w600, color: Colors.white));
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [_buildTitle(), _buildClearButton()],
    );
  }

  @override
  Widget build(BuildContext context) {
    final keywords = ref.watch(resourceSearchKeywordsViewModelProvider);

    return Column(
      children: [
        _buildHeader(),
        SizedBox(height: 10.w),
        Wrap(
          spacing: 10.w,
          runSpacing: 10.w,
          direction: Axis.horizontal,
          alignment: WrapAlignment.spaceAround,
          crossAxisAlignment: WrapCrossAlignment.start,
          children: [
            ...keywords.map((keyword) => Column(
                  children: [
                    ResourceKeywordCell(keyword: keyword),
                    SizedBox(height: 10.w), // 设置纵轴间隔
                  ],
                ))
          ],
        )
      ],
    );
  }
}
