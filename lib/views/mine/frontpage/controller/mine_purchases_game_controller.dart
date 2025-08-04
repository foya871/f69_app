import 'package:easy_refresh/easy_refresh.dart';
import 'package:f69_app/components/base_refresh/base_refresh_controller.dart';
import 'package:f69_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:f69_app/model/video_base_model.dart';
import 'package:f69_app/models/game_cell_model/game_cell_model.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../http/api/api.dart';

class MinePurchasesGameController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final PagingController<int, GameCellModel> pagingControllers =
      PagingController(firstPageKey: 1);

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await getPurchasesGameList(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getPurchasesGameList();
  }

  Future<IndicatorResult> getPurchasesGameList({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        pagingControllers.refresh();
      }
      final response = await Api.getPurchasesGameList(page: page, pageSize: 20);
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
