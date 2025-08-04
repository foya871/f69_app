import 'package:f69_app/generate/app_image_path.dart';
import 'package:f69_app/model/mine/vip_card_model.dart';
import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VipCardItemView extends StatelessWidget {
  final VipCardModel data;

  const VipCardItemView({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    var bgImage = data.isSelected!
        ? AppImagePath.mine_icon_vip_card_select
        : AppImagePath.mine_icon_vip_card_unselect;
    return Stack(
      children: <Widget>[
        Column(
          children: <Widget>[
            SizedBox(height: 10.w),
            Container(
              constraints: BoxConstraints(
                minWidth: double.infinity,
                minHeight: 158.w,
              ),
              padding: EdgeInsets.only(top: 10.w),
              decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage(bgImage),
                      fit: BoxFit.fitWidth,
                      filterQuality: FilterQuality.low)),
              child: _buildChild(),
            ),
          ],
        ),
        if (data.giveGold! > 0)
          Positioned(
              right: 0.w,
              top: 0.w,
              child: Container(
                width: 76.w,
                height: 22.w,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(AppImagePath.mine_icon_vip_give_gold),
                        fit: BoxFit.cover,
                        filterQuality: FilterQuality.low)),
                child: Padding(
                  padding: EdgeInsets.only(
                      left: 10.w, top: 2.w, right: 10.w, bottom: 2.w),
                  child: Text(
                    '送${data.giveGold}金币',
                    style: TextStyle(
                      color: COLOR.hexColor('#eb29c6'),
                      fontSize: 12.w,
                      fontWeight: FontWeight.w400,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              )),
      ],
    );
  }

  Widget _buildChild() {
    var discountImage = data.isSelected!
        ? AppImagePath.mine_icon_vip_card_discount_select
        : AppImagePath.mine_icon_vip_card_discount_unselect;
    return Column(
      children: <Widget>[
        Text(
          data.cardName!,
          style: TextStyle(
            color: Colors.white,
            fontSize: 12.w,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 6.w),
        Text(
          '¥${data.disPrice!.toInt()}',
          style: TextStyle(
            color: COLOR.hexColor('#eb29c6'),
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 6.w),
        Container(
          padding:
              EdgeInsets.only(left: 10.w, top: 2.w, right: 10.w, bottom: 2.w),
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(discountImage),
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.low)),
          child: Text(
            '已优惠¥${(data.price! - data.disPrice!).toInt()}',
            style: TextStyle(
              color: data.isSelected!
                  ? COLOR.hexColor('#fff')
                  : COLOR.hexColor('#2f1d38'),
              fontSize: 10.w,
              fontWeight: FontWeight.w400,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: 6.w),
        Padding(
          padding: EdgeInsets.only(left: 3.w, right: 3.w),
          child: Text(
            data.desc!.replaceAll('\n', ''),
            style: TextStyle(
              color: data.isSelected!
                  ? COLOR.hexColor('#fff')
                  : COLOR.hexColor('#cab6d3'),
              fontSize: 10.w,
              fontWeight: FontWeight.w400,
            ),
            maxLines: 4,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
