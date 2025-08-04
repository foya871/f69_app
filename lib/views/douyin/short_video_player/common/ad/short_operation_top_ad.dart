// import 'package:flutter/widgets.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// import '../../../../../components/ad_banner/rect_ad.dart';
// import '../../../../../components/safe_state.dart';
// import '../../../../../generate/app_image_path.dart';
// import '../../../../../model/advertisements/ad_resp_model.dart';
// import '../../../../../utils/enum.dart';
// import '../../../../../utils/extension.dart';
// import '../../../../../utils/initAdvertisementInfo.dart';

// class ShortOperationTopAd extends StatefulWidget {
//   const ShortOperationTopAd({super.key});

//   @override
//   State createState() => _ShortOperationTopAdState();
// }

// class _ShortOperationTopAdState extends SafeState<ShortOperationTopAd> {
//   static var _closed = false; //  全局
//   AdvertisementInfos? _ad;
//   @override
//   void initState() {
//     _ad = initWeightAdvertisementInfo(AdPlaceNameEnum.CORNER_LEVITATE);
//     super.initState();
//   }

//   Widget _buildClose() => Image.asset(
//         AppImagePath.short_close_ad,
//         width: 13.w,
//         height: 13.w,
//       ).onTap(() {
//         setState(() => _closed = true);
//       });

//   @override
//   Widget build(BuildContext context) => (_ad == null || _closed)
//       ? const SizedBox.shrink()
//       : Column(
//           children: [
//             _buildClose(),
//             RectAd(_ad!, width: 80.w, height: 80.w),
//           ],
//         );
// }
