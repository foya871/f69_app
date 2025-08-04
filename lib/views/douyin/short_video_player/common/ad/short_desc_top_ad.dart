import 'dart:async';

import 'package:f69_app/components/ImageView.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../assets/styles.dart';
import '../../../../../components/safe_state.dart';
import '../../../../../model/advertisements/ad_resp_model.dart';
import '../../../../../utils/color.dart';
import '../../../../../utils/enum.dart';
import '../../../../../utils/initAdvertisementInfo.dart';

class ShortDescTopAd extends StatefulWidget {
  final EdgeInsets? margin;
  const ShortDescTopAd({super.key, this.margin});

  @override
  State createState() => _State();
}

class _State extends SafeState<ShortDescTopAd> {
  static const maxSeconds = 12;
  late int _remainingSeconds;
  late Timer _timer;
  late final AdvertisementInfos? _ad;

  @override
  void initState() {
    super.initState();
    _ad = initWeightAdvertisementInfo(AdPlaceNameEnum.PLAY_MARK);
    _remainingSeconds = maxSeconds;
    _startCountdown();
  }

  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _remainingSeconds--;
        if (_remainingSeconds <= 0) {
          _timer.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_ad == null || _remainingSeconds <= 0) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: widget.margin,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ImageView(
            src: _ad.adImage ?? '',
            width: 150.w,
            height: 30.w,
            fit: BoxFit.cover,
            borderRadius: Styles.borderRadius.all(4.w),
          ),
          Positioned(
            top: -10.w,
            right: -10.w,
            child: Container(
              decoration: BoxDecoration(
                color: COLOR.black.withValues(alpha: 0.7),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                '$_remainingSeconds',
                style: TextStyle(color: COLOR.white, fontSize: 12.w),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
