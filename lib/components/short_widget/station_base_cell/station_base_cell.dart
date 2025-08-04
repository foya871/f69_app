import 'package:collection/collection.dart';
import 'package:f69_app/generate/app_image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../assets/styles.dart';
import '../../../model/station_model.dart';
import '../../../utils/enum.dart';
import '../../../utils/extension.dart';
import '../../easy_button.dart';
import '../../get_builder.dart';
import '../video_base_cell.dart';
import 'station_base_cell_controller.dart';

class StationBaseCell extends StatelessWidget {
  final StationBaseCellController controller;
  final double? buttonWidth;
  final EdgeInsets? padding;

  StationBaseCell({
    super.key,
    required StationModel station,
    this.buttonWidth,
    this.padding,
  }) : controller = StationBaseCellController(station);

  Widget _buildTitle(StationBaseCellController _) {
    return Text(
      _.station.stationName,
      style: TextStyle(
        fontSize: Styles.fontSize.m,
        color: Styles.color.whiteText,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildVideos(StationBaseCellController _) {
    final children = <Widget>[];
    final style = _.station.type;
    final videos = [..._.data];
    if (style == StationTypeEnum.column3) {
      final slices = videos.slices(3);
      for (final slice in slices) {
        children.add(
          Row(
            children: slice
                .map((e) => VideoBaseCell.smallVertical(video: e))
                .toList()
                .joinWidth(5.w),
          ),
        );
      }
    } else {
      if (style == StationTypeEnum.column2FirstBig) {
        final first = videos.firstOrNull;
        if (first != null) {
          children.add(VideoBaseCell.big(video: first));
          videos.removeAt(0);
        }
      }

      final slices = videos.slices(2).toList();
      for (final slice in slices) {
        children.add(
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: slice.map((e) => VideoBaseCell.small(video: e)).toList(),
          ),
        );
      }
    }

    return Column(children: children.joinHeight(10.w));
  }

  Widget _buildButtons(StationBaseCellController _) {
    final buttonTextStyle = TextStyle(
      color: Styles.color.whiteText,
      fontSize: Styles.fontSize.s,
    );
    final buttonWidth = this.buttonWidth ?? 166.w;
    final buttonBgColor = Styles.color.lightBgColor;
    final buttonBorderRadius = Styles.borderRaidus.xs;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        EasyButton.child(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(AppImagePath.images_icons_refresh, width: 17.w, height: 17.w),
              SizedBox(width: 4.w),
              Text('换一换', style: buttonTextStyle),
            ],
          ),
          width: buttonWidth,
          backgroundColor: buttonBgColor,
          borderRadius: buttonBorderRadius,
          onTap: _.onTapChange,
        ),
        EasyButton.child(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(AppImagePath.images_icons_play_pink, width: 17.w, height: 17.w),
              SizedBox(width: 4.w),
              Text('更多影片', style: buttonTextStyle),
            ],
          ),
          width: buttonWidth,
          backgroundColor: buttonBgColor,
          borderRadius: buttonBorderRadius,
          onTap: _.onTapMore,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return LocalGetBuilder<StationBaseCellController>(
      init: controller,
      builder: (_) {
        return Padding(
          padding: padding ?? EdgeInsets.zero,
          child: Column(
            children: [
              Align(alignment: Alignment.centerLeft, child: _buildTitle(_)),
              SizedBox(height: 10.w),
              _buildVideos(_),
              SizedBox(height: 16.w),
              _buildButtons(_),
            ],
          ),
        );
      },
    );
  }
}
