import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../components/ad_banner/rect_ad.dart';
import '../../../../../components/safe_state.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../model/advertisements/ad_resp_model.dart';
import '../../../../../utils/enum.dart';
import '../../../../../utils/extension.dart';
import '../../../../../utils/initAdvertisementInfo.dart';

class ShortVPTopAd extends StatefulWidget {
  const ShortVPTopAd({super.key});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<ShortVPTopAd> {
  AdvertisementInfos? ad;
  static bool _adClosed = false; // 全局

  @override
  void initState() {
    ad = initWeightAdvertisementInfo(AdPlaceNameEnum.CORNER_LEVITATE);
    super.initState();
  }

  Widget _buildAd() => RectAd(
        ad!,
        width: 80.w,
        height: 80.w,
        fit: BoxFit.cover,
        borderRadius: BorderRadius.zero,
      );

  Widget _buildClose() => Image.asset(
        AppImagePath.short_close_ad,
        width: 18.w,
        height: 18.w,
      ).onOpaqueTap(() {
        setState(() {
          _adClosed = true;
        });
      });

  @override
  Widget build(BuildContext context) {
    if (ad == null || _adClosed) return const SizedBox.shrink();
    return Stack(
      clipBehavior: Clip.none,
      children: [
        _buildAd(),
        Positioned(
          right: -9.w,
          top: -9.w,
          child: _buildClose(),
        )
      ],
    );
  }
}
