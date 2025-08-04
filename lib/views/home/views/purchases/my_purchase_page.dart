import 'package:f69_app/components/base_refresh/base_refresh_simple_widget.dart';

import '../../../../components/grid_view/heighted_grid_view.dart';
import '../../../../components/short_widget/video_base_cell.dart';
import '../../controllers/purchases/my_purchase_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../utils/extension.dart';

class MyPurchasePage extends GetView<MyPurchasePageController> {
  const MyPurchasePage({super.key});

  AppBar _buildAppBar() => AppBar(title: const Text('我的购买'));

  Widget _buildBody() {
    return Obx(
      () => HeightedGridView(
        inScrollWidget: false,
        crossAxisCount: 2,
        itemCount: controller.data.length,
        itemBuilder: (_, index) => VideoBaseCell(
          width: 167.w,
          imageHeight: 96.w,
          video: controller.data[index],
        ),
        noData: controller.dataInited,
      ),
    ).baseMarginLtr;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: BaseRefreshSimpleWidget(controller, child: _buildBody()),
    );
  }
}
