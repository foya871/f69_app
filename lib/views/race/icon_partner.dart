/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-12-25 17:34:36
 * @LastEditors: wangdazhuang
 * @LastEditTime: 2025-02-22 17:00:24
 * @FilePath: /f69_app/lib/src/views/race/icon_partner.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/partner_classify/partner_model.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/utils/partner_jump.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IconPartner extends StatefulWidget {
  final int classifyPId;
  const IconPartner({super.key, required this.classifyPId});

  @override
  State<IconPartner> createState() => _IconPartner();
}

class _IconPartner extends State<IconPartner> {
  List<PartnerModel> ads = [];

  Future initdata() async {
    final resp = await httpInstance.get<PartnerModel>(
        url: 'sys/partner/list',
        queryMap: {'labelType': 0, 'classifyPId': widget.classifyPId},
        complete: PartnerModel.fromJson);

    if (resp != null) {
      setState(() {
        ads = resp;
      });
    }
  }

  @override
  void initState() {
    initdata();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (ads.isEmpty) return const SizedBox.shrink().sliver;
    return Wrap(
      spacing: 14.w,
      runSpacing: 10.w,
      children: ads.map((v) {
        return Column(
          children: [
            SizedBox(
              width: 74.w,
              height: 74.w,
              child: ImageView(src: v.icon ?? '', fit: BoxFit.fill),
            ),
            SizedBox(
              height: 10.w,
            ),
            Container(
              width: 74.w,
              alignment: Alignment.center,
              child: Text(
                '${v.name}',
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: TextStyle(color: Colors.white, fontSize: 13.w),
              ),
            )
          ],
        ).onOpaqueTap(() {
          partnerJump(context, v);
        });
      }).toList(),
    ).marginHorizontal(10.w).sliver;
  }
}
