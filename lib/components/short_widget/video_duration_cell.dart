import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../assets/styles.dart';
import '../../utils/utils.dart';
import '../easy_button.dart';

class VideoDurationCell extends StatelessWidget {
  final int? playTime;

  const VideoDurationCell({super.key, required this.playTime});
  @override
  Widget build(BuildContext context) {
    final text = Utils.secondsToTime(playTime);
    final textStyle = TextStyle(
      fontSize: Styles.fontSize.xs,
      color: Styles.color.whiteText,
    );
    return Positioned(
      bottom: 6.w,
      right: 6.w,
      child: EasyButton.child(
        Text(text, style: textStyle),
        height: 16.w,
        minWidth: 40.w,
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        borderRadius: Styles.borderRaidus.xs,
        backgroundColor: Styles.color.whiteTextOpacityBg,
      ),
    );
  }
}
