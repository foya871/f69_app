import 'package:f69_app/components/ad_banner/universal_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../model/station_model.dart';
import '../../../utils/ad_utils.dart';
import '../../ad_banner/insert_ad.dart';
import 'station_base_cell.dart';

class StationOrInsertAdCell extends StatelessWidget {
  final StationOrAdPlaceHolderModel model;
  final EdgeInsets? padding;
  const StationOrInsertAdCell(
    this.model, {
    super.key,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    if (model is StationModel) {
      return StationBaseCell(
        station: model,
        padding: padding,
      );
    } else if (model is InsertAdPlaceHolderModel) {
      return Container(
        padding: padding ?? EdgeInsets.zero,
        child: SizedBox(
          height: 180.w,
          child: UniversalBanner.fromPlaceholder(model, height: 180.w),
        ),
      );
    } else {
      assert(false, 'StationOrInsertAdCell bad mode $model');
      return const SizedBox.shrink();
    }
  }
}
