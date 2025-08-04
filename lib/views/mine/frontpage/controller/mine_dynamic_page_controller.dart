import 'package:easy_refresh/easy_refresh.dart';
import 'package:f69_app/components/base_refresh/base_refresh_controller.dart';
import 'package:f69_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../http/api/api.dart';
import '../../../../model/community/community_model.dart';

class MineDynamicPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final PagingController<int, CommunityModel> pagingControllers =
      PagingController(firstPageKey: 1);

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getMineDynamic(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getMineDynamic();
  }

  Future<IndicatorResult> getMineDynamic({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingControllers.refresh();
      }
      final response =
          await Api.getPersonDynamicList(userId: 0, page: page, pageSize: 20);
      if (response!.isNotEmpty) {
        pagingControllers.appendPage(response, page);
        return IndicatorResult.success;
      } else {
        if (isRefresh) {
          pagingControllers.appendLastPage([]);
          return IndicatorResult.success;
        } else {
          pagingControllers.appendLastPage([]);
          return IndicatorResult.noMore;
        }
      }
    } catch (e) {
      return IndicatorResult.fail;
    }
  }
}
