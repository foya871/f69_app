import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../components/grid_view/heighted_grid_view.dart';
import '../../../../components/short_widget/video_base_cell.dart';
import '../../../../utils/extension.dart';
import '../../controllers/theme/theme_page_controller.dart';

class ThemePage extends GetView<ThemePageController> {
  const ThemePage({super.key});

  Widget _buildBody() {
    return BaseRefreshSimpleWidget(
      controller,
      child: Obx(
        () {
          final data = controller.data;
          return HeightedGridView(
            crossAxisCount: 2,
            itemCount: data.length,
            itemBuilder: (_, index) => VideoBaseCell.small(video: data[index]),
            rowSepratorBuilder: (ctx, i) => SizedBox(height: 12.w),
            noData: controller.dataInited,
          );
        },
      ),
    ).baseMarginLtr;
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Obx(() => Text(controller.title.value))),
        body: _buildBody(),
      );
}
