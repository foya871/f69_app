/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-27 20:24:08
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2025-01-06 16:11:22
 * @FilePath: /f69_app/lib/src/views/resource_search/resource_search_enter_page.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/components/ad_banner/universal_banner.dart';
import 'package:f69_app/modules/resource_search_app_bar/resource_search_app_bar.dart';
import 'package:f69_app/modules/resource_search_history_view/resource_search_history_view.dart';
import 'package:f69_app/modules/resource_search_hot_keywords_view/resource_search_hot_keywords_view.dart';
import 'package:f69_app/utils/enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResourceSearchEnterPage extends ConsumerStatefulWidget {
  const ResourceSearchEnterPage({super.key});

  @override
  ConsumerState<ResourceSearchEnterPage> createState() =>
      _ResourceSearchEnterPageState();
}

class _ResourceSearchEnterPageState
    extends ConsumerState<ResourceSearchEnterPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: const PreferredSize(
          preferredSize: Size.fromHeight(kToolbarHeight),
          child: ResourceSearchAppBar(),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 13.w),
            child: Column(
              children: [
                const UniversalBanner(
                  adress: AdPlaceNameEnum.SEARCH_BANNER,
                ),
                SizedBox(
                  height: 15.w,
                ),
                const ResourceSearchHistoryView(),
                SizedBox(height: 10.w),
                const ResourceSearchHotKeywordsView(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
