import 'package:f69_app/components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../http/api/api.dart';

const _pageSize = 20;

class MyPurchasePageController extends BaseRefreshSimpleController {
  @override
  bool get useObs => true;

  @override
  Future<List?> dataFetcher(int page, {required bool isRefresh}) {
    return Api.fetchMyPurchase(
      page: page,
      pageSize: _pageSize,
    );
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}
