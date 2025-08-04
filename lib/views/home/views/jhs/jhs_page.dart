import 'package:f69_app/components/base_refresh/base_refresh_simple_widget.dart';
import 'package:f69_app/components/no_more/no_data_list_view.dart';

import '../../../../components/short_widget/jhs_collection_cell.dart';
import '../../controllers/jhs/jhs_page_controller.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class JhsPage extends GetView<JhsPageController> {
  const JhsPage({super.key});
  AppBar _buildAppBar() => AppBar(title: const Text('聚划算'));

  Widget _buildBody() => Obx(() {
        return NoDataListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          itemBuilder: (_, index) {
            return JhsCollectionCell(
              info: controller.data[index],
              onTapBtn: (id) => Get.toJhsDetail(id: id),
            );
          },
          separatorBuilder: (_, __) => SizedBox(height: 10.w),
          itemCount: controller.data.length,
          noData: controller.dataInited,
        );
      }).baseMarginLtr;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: BaseRefreshSimpleWidget(controller, child: _buildBody()),
    );
  }
}
