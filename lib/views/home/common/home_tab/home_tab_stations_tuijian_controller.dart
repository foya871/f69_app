import 'package:get/get.dart';

import '../../../../http/api/api.dart';
import '../../../../model/station_model.dart';
import '../../../../services/app_service.dart';
import 'home_tab_stations_base_controller.dart';

const _pageSize = 20;
const _useObs = true;

class HomeTabStationsTuijianController extends HomeTabStationsBaseController {
  HomeTabStationsTuijianController({required super.classify});

  @override
  bool get useObs => _useObs;

  @override
  bool noMoreChecker(List<StationModel> resp) => resp.length < _pageSize;

  @override
  Future<List<StationModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    final stationsFuture = Api.fetchStationsByClassifyId(
      classifyId: classify.classifyId,
      page: page,
      pageSize: _pageSize,
    );
    final appService = Get.find<AppService>();
    if (isRefresh) {
      final deductFuture = appService.updateDeducts();
      await deductFuture;
    }

    return stationsFuture;
  }
}
