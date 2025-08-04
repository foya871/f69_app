import '../../../../components/base_refresh/base_refresh_share_tab_controller.dart';
import '../../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../model/home/home_models.dart';

abstract class HomeTabBaseController<E> extends BaseRefreshSimpleController<E> {
  final HomeClassifyModel classify;

  HomeTabBaseController({required this.classify});
}

abstract class HomeTabBaseShareTabContorller
    extends BaseRefreshShareTabController {
  final HomeClassifyModel classify;

  HomeTabBaseShareTabContorller({required this.classify});
}
