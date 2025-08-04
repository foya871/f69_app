/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-12-25 19:55:30
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2025-01-04 16:06:58
 * @FilePath: /f69_app/lib/src/views/race/list_partner.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/components/keep_alive_wrapper.dart';
import 'package:f69_app/components/no_more/no_more.dart';
import 'package:f69_app/http/service/api_service.dart';
import 'package:f69_app/model/partner_classify/partner_model.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/extension.dart';
import 'package:f69_app/utils/partner_jump.dart';
import 'package:f69_app/views/race/icon_partner.dart';
import 'package:f69_app/views/race/text_partner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class ListPartner extends StatefulWidget {
  final int type;
  final int classifyPId;

  const ListPartner({super.key, required this.classifyPId, required this.type});

  @override
  State<StatefulWidget> createState() => _ListPartner();
}

class _ListPartner extends State<ListPartner> {
  final _pageSize = 30;
  final PagingController<int, PartnerModel> _pagingController =
      PagingController(firstPageKey: 1);

  Future _initListData(int pageKey) async {
    final resp = await httpInstance.get<PartnerModel>(
        url: 'sys/partner/list',
        queryMap: {
          'pageSize': _pageSize,
          'page': pageKey,
          'labelType': 2,
          'classifyPId': widget.classifyPId
        },
        complete: PartnerModel.fromJson);
    final isLastPage = resp.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(resp);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(resp, nextPageKey as int?);
    }
  }

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  Widget _buildItemType1(PartnerModel partner) {
    return Row(
      children: [
        SizedBox(
          width: 74.w,
          height: 74.w,
          child: ImageView(src: partner.icon ?? '', fit: BoxFit.fill),
        ),
        SizedBox(
          width: 14.w,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${partner.name}',
                style: TextStyle(
                    fontSize: 15.w,
                    color: Colors.white,
                    fontWeight: FontWeight.w600),
              ),
              Text(
                '${partner.info}',
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: const Color.fromRGBO(255, 255, 255, 0.6),
                    fontSize: 12.w,
                    height: 1.25),
              )
            ],
          ),
        ),
        Container(
          width: 74.w,
          height: 30.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: COLOR.hexColor('#eb29c6'),
              borderRadius: BorderRadius.circular(15.w)),
          child: Text(
            '立即下载',
            style: TextStyle(color: Colors.white, fontSize: 13.w),
          ),
        )
      ],
    ).marginOnly(left: 10.w, right: 10.w, bottom: 14.w).onOpaqueTap(() {
      partnerJump(Get.context!, partner);
    });
  }

  Widget _buildItemType2(PartnerModel partner) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 340.w,
          height: 170.w,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.w)),
          child: ImageView(
            src: partner.icon ?? '',
            fit: BoxFit.fill,
          ),
        ),
        SizedBox(
          height: 8.w,
        ),
        Text(
          '${partner.name}',
          style: TextStyle(color: Colors.white, fontSize: 14.w),
        )
      ],
    ).marginSymmetric(horizontal: 10.w).onOpaqueTap(() {
      partnerJump(Get.context!, partner);
    });
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
        child: CustomScrollView(
      slivers: [
        SizedBox(
          height: 16.w,
        ).sliver,
        widget.type == 1
            ? IconPartner(
                classifyPId: widget.classifyPId,
              )
            : const SizedBox.shrink().sliver,
        widget.type == 1
            ? TextPartner(
                classifyPId: widget.classifyPId,
              )
            : const SizedBox.shrink().sliver,
        SizedBox(
          height: widget.type == 1 ? 20.w : 0,
        ).sliver,
        PagedSliverList<int, PartnerModel>(
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<PartnerModel>(
              noMoreItemsIndicatorBuilder: (_) {
            return const NoMore();
          }, noItemsFoundIndicatorBuilder: (_) {
            return const SizedBox.shrink();
          }, itemBuilder: (context, item, index) {
            return widget.type == 1
                ? _buildItemType1(item)
                : _buildItemType2(item);
          }),
        )
      ],
    ));
  }
}
