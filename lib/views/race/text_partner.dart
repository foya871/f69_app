/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-12-25 19:31:23
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-12-25 20:54:18
 * @FilePath: /f69_app/lib/src/views/race/text_partner.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/partner_classify/partner_model.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/utils/partner_jump.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextPartner extends StatefulWidget {
  final int classifyPId;
  const TextPartner({super.key, required this.classifyPId});

  @override
  State<TextPartner> createState() => _TextPartner();
}

class _TextPartner extends State<TextPartner> {
  List<PartnerModel> ads = [];

  Future initdata() async {
    final resp = await httpInstance.get<PartnerModel>(
        url: 'sys/partner/list',
        queryMap: {'labelType': 1, 'classifyPId': widget.classifyPId},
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
    return Column(
      children: [
        SizedBox(
          height: 22.w,
        ),
        Text(
          '装机必备',
          style: TextStyle(
              color: COLOR.hexColor('#eb29c6'),
              fontSize: 16.w,
              fontWeight: FontWeight.w600),
        ),
        SizedBox(
          height: 16.w,
        ),
        Wrap(
          spacing: 8.w,
          runSpacing: 10.w,
          children: ads.map((v) {
            return Container(
              width: 108.w,
              height: 28.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6.w),
                  color: COLOR.hexColor('#eb29c6')),
              child: Text(
                '${v.name}',
                style: TextStyle(color: Colors.white, fontSize: 12.w),
              ),
            ).onTap(() {
              partnerJump(context, v);
            });
          }).toList(),
        ).marginHorizontal(10.w)
      ],
    ).sliver;
  }
}
