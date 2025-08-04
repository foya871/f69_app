import '../../../../http/api/api.dart';
import '../../../../model/station_model.dart';
import 'home_tab_stations_base_controller.dart';

const _pageSize = 20;
const _useObs = true;

class HomeTabStationsGeneralController extends HomeTabStationsBaseController {
  HomeTabStationsGeneralController({required super.classify});

  @override
  bool get useObs => _useObs;

  @override
  bool noMoreChecker(List<StationModel> resp) => resp.length < _pageSize;

  @override
  Future<List<StationModel>?> dataFetcher(int page, {required bool isRefresh}) {
    return Api.fetchStationsByClassifyId(
      classifyId: classify.classifyId,
      page: page,
      pageSize: _pageSize,
    );
  }
}
