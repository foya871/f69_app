import '../../../../http/api/api.dart';
import '../../../../model/blogger/blogger_models.dart';
import '../../../../model/station_model.dart';
import '../../../../utils/enum.dart';
import 'home_tab_stations_base_controller.dart';

const _pageSize = 20;
const _useObs = true;

class HomeTabStationsBloggerController extends HomeTabStationsBaseController {
  HomeTabStationsBloggerController({required super.classify});

  final bloggers = <BloggerModel>[];

  @override
  bool get useObs => _useObs;

  @override
  bool noMoreChecker(List<StationModel> resp) => resp.length < _pageSize;

  @override
  Future<List<StationModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    Future<List<BloggerModel>?>? bloggerFuture;
    if (isRefresh) {
      bloggerFuture = Api.fetchBloggerRecommendList(UserUpTypeEnum.star);
    }
    final stationFuture = Api.fetchStationsByClassifyId(
      classifyId: classify.classifyId,
      page: page,
      pageSize: _pageSize,
    );
    List<BloggerModel>? bloggers;
    if (bloggerFuture != null) {
      bloggers = await bloggerFuture; // 这里允许错误
      _setBloggers(bloggers);
    }
    final stations = await stationFuture;
    return stations;
  }

  void _setBloggers(List<BloggerModel>? bloggers) {
    this.bloggers.clear();
    if (bloggers != null) {
      this.bloggers.addAll(bloggers);
    }
  }
}
