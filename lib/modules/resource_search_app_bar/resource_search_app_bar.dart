import 'package:f69_app/providers/resource/resource_search_keyword/resource_search_keyword.dart';
import 'package:f69_app/providers/resource/resource_search_keywords/resource_search_keywords.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/views/resource_search/resource_search_result_page.dart';
// import 'package:f69_app/src/views/resource_search/resource_search_result_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

class ResourceSearchAppBar extends ConsumerStatefulWidget {
  const ResourceSearchAppBar({
    super.key,
    this.isReplace = false,
  });

  final bool isReplace;

  @override
  ConsumerState<ResourceSearchAppBar> createState() =>
      _ResourceSearchAppBarState();
}

class _ResourceSearchAppBarState extends ConsumerState<ResourceSearchAppBar> {
  late TextEditingController keywordController;

  @override
  void initState() {
    keywordController = TextEditingController(
        text: ref.read(resourceSearchKeywordViewModelProvider));
    super.initState();
  }

  void _pushJump(BuildContext context, String keyword) {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => ResourceSearchResultPage(keyword: keyword)));
  }

  void _replaceJump(BuildContext context, String keyword) {
    Navigator.pushReplacement(
        context,
        MaterialPageRoute(
            builder: (context) => ResourceSearchResultPage(keyword: keyword)));
  }

  void _handleSearch(BuildContext context) {
    String text = keywordController.text;
    if (text.isEmpty) {
      SmartDialog.showToast('请输入搜索内容');
      return;
    }
    ref.read(resourceSearchKeywordViewModelProvider.notifier).setKeyword(text);

    if (widget.isReplace) {
      _replaceJump(context, text);
    } else {
      _pushJump(context, text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final keyword = ref.watch(resourceSearchKeywordViewModelProvider);
    keywordController.text = keyword;
    return AppBar(
      title: Row(
        children: [
          Expanded(
              child: Container(
            height: 32.w,
            decoration: const BoxDecoration(
                color: Color.fromRGBO(255, 255, 255, 0.1),
                borderRadius: BorderRadius.all(Radius.circular(18))),
            padding: EdgeInsets.symmetric(vertical: 7.w, horizontal: 13.w),
            child: TextField(
              controller: keywordController,
              decoration: const InputDecoration(
                hintText: '输入搜索内容',
                border: InputBorder.none,
                hintStyle: TextStyle(color: Colors.white54),
              ),
              style: const TextStyle(color: Colors.white),
              onSubmitted: (value) {
                // 处理搜索逻辑
                _handleSearch(context);
              },
            ),
          )),
          SizedBox(
            width: 16.w,
          ),
          GestureDetector(
            onTap: () {
              // 处理搜索逻辑
              _handleSearch(context);
            },
            child: Text(
              '搜索',
              style:
                  TextStyle(color: COLOR.hexColor('#eb29c6'), fontSize: 14.sp),
            ),
          ),
        ],
      ),
    );
  }
}
