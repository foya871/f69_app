import 'package:get/get.dart';

import '../../../http/api/api.dart';
import '../../../model/station_model.dart';
import '../../../model/video_base_model.dart';
import '../../../routes/routes.dart';
import '../../base_refresh/base_data_keeper.dart';
import '../../base_refresh/base_refresh_page_counter.dart';

class StationBaseCellController extends GetxController
    with BaseRefreshPageCounter, BaseDataKeeper<VideoBaseModel> {
  final StationModel station;
  bool _noMore = false;

  StationBaseCellController(this.station);

  @override
  void onInit() {
    resetPage(page + 1); // 第2页开始
    data.addAll(station.videoList);
    super.onInit();
  }

  // 换一换
  void onTapChange() async {
    if (_noMore) return;
    final resp = await Api.fetchVideosChangeByStationId(
      stationId: station.stationId,
      page: page,
      pageSize: station.pageSize,
    );
    if (resp == null) return;

    if (resp.isEmpty) {
      // 最后一页没数据，不刷新
      _noMore = true;
      return;
    }
    setData(resp);
    incPage();

    update();
  }

  // 更多影片
  void onTapMore() => Get.toStationDetail(station.stationId);
}
