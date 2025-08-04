import 'package:f69_app/model/mine/record_model.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VipRecordItem extends StatelessWidget {
  final RecordModel data;

  const VipRecordItem({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    var amountStr = data.mark == 1 ? '+${data.amount}元' : '-${data.amount}元';
    return Column(
      children: <Widget>[
        Flex(
          direction: Axis.horizontal,
          children: <Widget>[
            Expanded(
              flex: 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(height: 15.w),
                  Text(data.title!,
                      style: TextStyle(
                        color: COLOR.hexColor("#fff"),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                      )),
                  SizedBox(height: 8.w),
                  Text(
                      Utils.dateFmt(
                          data.createdAt!, ["yyyy", "-", "mm", "-", "dd"]),
                      style: TextStyle(
                        color: COLOR.hexColor("#a1a2a7"),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                      )),
                  SizedBox(height: 15.w),
                ],
              ),
            ),
            Text(amountStr,
                style: TextStyle(
                  color: COLOR.hexColor("#fff"),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                )),
          ],
        ),
        Divider(
          height: 1.w,
          color: COLOR.hexColor('#1AFFFFFF'),
        ),
      ],
    );
  }
}
