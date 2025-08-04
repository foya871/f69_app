import 'package:f69_app/components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../http/api/api.dart';
import '../../../../model/jhs/jhs_models.dart';

const _pageSize = 15;

class JhsPageController
    extends BaseRefreshSimpleController<JhsCollectionModel> {
  @override
  bool get useObs => true;

  @override
  Future<List<JhsCollectionModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchJhsCollectionList(
      page: page,
      pageSize: _pageSize,
    );
  }

  @override
  bool noMoreChecker(List<JhsCollectionModel> resp) => resp.length < _pageSize;
}
