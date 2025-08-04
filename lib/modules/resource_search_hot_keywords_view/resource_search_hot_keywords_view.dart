import 'package:f69_app/components/resource_keyword_cell/resource_keyword_cell.dart';
import 'package:f69_app/providers/resource/resource_search_hot_keywords/resource_search_hot_keywords.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResourceSearchHotKeywordsView extends ConsumerStatefulWidget {
  const ResourceSearchHotKeywordsView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ResourceSearchHotKeywordsViewState();
}

class _ResourceSearchHotKeywordsViewState
    extends ConsumerState<ResourceSearchHotKeywordsView> {
  @override
  void initState() {
    super.initState();
  }

  Widget _buildTitle() {
    return Text('热门搜索',
        style: TextStyle(
            fontSize: 15.sp, fontWeight: FontWeight.w600, color: Colors.white));
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildTitle(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<List<String>> keywords =
        ref.watch(resourceSearchHotKeywordsViewModelProvider);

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
          children: keywords.when(
            data: (data) => data
                .map((keyword) => ResourceKeywordCell(keyword: keyword))
                .toList(),
            error: (error, stack) => [Text('Error: $error')],
            loading: () => [const CircularProgressIndicator()],
          ),
        ),
      ],
    );
  }
}
