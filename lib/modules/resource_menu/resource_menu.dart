// import 'package:f69_app/src/routes/routes.dart';
import 'package:f69_app/utils/color.dart';
// import 'package:f69_app/src/views/products/product_orders.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

import '../../generate/app_image_path.dart';
// import 'package:get/get.dart';

class ResourceMenuView extends ConsumerStatefulWidget {
  const ResourceMenuView(
      {super.key,
      required this.tag,
      required this.onTap2ProductOrders,
      required this.onTap2Service});

  final String tag;

  final void Function() onTap2ProductOrders;

  final void Function() onTap2Service;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ResourceMenuViewState();
}

// ic_menu_order
/// images/icons/ic_menu_server
class _ResourceMenuViewState extends ConsumerState<ResourceMenuView> {
  Widget _buildClose() {
    return Positioned(
      top: 32.w,
      right: 15.w,
      child: GestureDetector(
        onTap: () {
          // Navigator.pop(context);
          SmartDialog.dismiss(tag: widget.tag);
        },
        child: Image.asset(
          AppImagePath.images_icons_ic_close_white,
          width: 16.w,
          height: 16.w,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Container(
          width: double.infinity,
          height: 180.h,
          decoration: BoxDecoration(
            color: COLOR.hexColor('#1c182d'),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.w),
              topRight: Radius.circular(20.w),
            ),
          ),
          child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 40.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      widget.onTap2ProductOrders();
                      SmartDialog.dismiss(tag: widget.tag);
                      // Navigator.push(context,
                      //     MaterialPageRoute(builder: (BuildContext context) {
                      //   return const ProductOrdersViewPage();
                      // }));
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          AppImagePath.images_icons_ic_menu_order,
                          width: 60,
                          height: 60,
                        ),
                        SizedBox(
                          height: 6.w,
                        ),
                        Text(
                          '订单',
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: COLOR.hexColor('#ffffff'),
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 60.w,
                  ),
                  GestureDetector(
                    onTap: () {
                      widget.onTap2Service();
                      SmartDialog.dismiss(tag: widget.tag);
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          AppImagePath.images_icons_ic_menu_server,
                          width: 60,
                          height: 60,
                        ),
                        SizedBox(
                          height: 6.w,
                        ),
                        Text(
                          '客服',
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: COLOR.hexColor('#ffffff'),
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                ],
              ))),
      _buildClose()
    ]);
  }
}
