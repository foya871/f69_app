import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marqueer/marqueer.dart';

import '../../assets/styles.dart';
import '../../model/deduct/deduct_models.dart';
import '../../utils/ad_jump.dart';
import '../../utils/extension.dart';

class MarqueerList extends StatelessWidget {
  final List<Widget> widgets;
  final Widget? sepreate;
  final MarqueerDirection? direction;
  final double? speed;
  // models时用到
  final TextStyle? textStyle;

  const MarqueerList(this.widgets,
      {super.key, this.sepreate, this.direction, this.speed})
      : textStyle = null;

  MarqueerList.single(Widget widget,
      {super.key, this.sepreate, this.direction, this.speed})
      : widgets = [widget],
        textStyle = null;

  MarqueerList.deducts(
    List<DeductTypeModel> models, {
    super.key,
    this.sepreate,
    this.direction,
    this.speed,
    this.textStyle,
  }) : widgets = models
            .map(
              (e) => Text(
                e.remark,
                style: textStyle ?? TextStyle(fontSize: Styles.fontSize.xs),
              ).onTap(() => kAdjump(e.actUrl, 0)),
            )
            .toList();

  @override
  Widget build(BuildContext context) {
    return Marqueer.builder(
      pps: speed ?? 15,
      direction: direction ?? MarqueerDirection.rtl,
      restartAfterInteractionDuration: const Duration(seconds: 3),
      itemBuilder: (_, index) {
        final i = index % widgets.length;
        return widgets[i];
      },
      separatorBuilder: (_, index) {
        return sepreate ?? SizedBox(width: 64.w);
      },
    );
  }
}
