import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/model/mine/vip_privilege_model.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VipPrivilegeItemView extends StatelessWidget {
  final VipPrivilegeModel data;

  const VipPrivilegeItemView({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: <Widget>[
        Container(
          width: 40,
          height: 40,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
          ),
          child: ImageView(
            src: '${data.icon}',
            width: double.maxFinite,
            height: double.maxFinite,
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            '${data.desc}',
            style: TextStyle(
              color: COLOR.hexColor('#fff'),
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.start,
          ),
        ),
      ],
    );
  }
}
