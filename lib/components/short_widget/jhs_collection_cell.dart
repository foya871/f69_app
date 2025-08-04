import 'package:easy_rich_text/easy_rich_text.dart';
import '../../assets/styles.dart';
import '../ImageView.dart';
import '../easy_button.dart';
import '../../model/jhs/jhs_models.dart';
import '../../utils/enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_stars/flutter_rating_stars.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// 一个聚划算在 列表页
class JhsCollectionCell extends StatelessWidget {
  final JhsCollectionModel info;
  final ValueCallback<int>? onTapBtn;
  const JhsCollectionCell({super.key, required this.info, this.onTapBtn});

  Widget _buildDivider() {
    return Divider(color: Styles.color.whiteDivider, height: 1.w);
  }

  Widget _buildTitle() {
    final style = TextStyle(
      color: Styles.color.whiteText,
      fontSize: Styles.fontSize.m,
      fontWeight: FontWeight.bold,
      overflow: TextOverflow.ellipsis,
    );
    return Text(info.collectionName, style: style);
  }

  Widget _buildCover() {
    return ImageView(
      src: info.collectionCoverImg,
      width: double.infinity,
      height: 160.w,
      borderRadius: Styles.borderRaidus.m,
    );
  }

  Widget _buildVideoCount() {
    final textStyle = TextStyle(
        color: Styles.color.greyWhiteText, fontSize: Styles.fontSize.s);
    final count = '${info.videoNum}';
    return EasyRichText(
      '内含$count部视频',
      defaultStyle: textStyle,
      patternList: [
        EasyRichTextPattern(
          targetString: count,
          style: TextStyle(color: Styles.color.primaryPink),
        )
      ],
    );
  }

  Widget _buildSaleInfo() {
    final textStyle =
        TextStyle(color: Styles.color.whiteText, fontSize: Styles.fontSize.s);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('已出售：${info.incomeCount}次', style: textStyle),
        Text('价格：${info.priceText}金币', style: textStyle),
      ],
    );
  }

  Widget _ratingStar(int star) {
    return RatingStars(
      value: star.toDouble(),
      starSize: 5, // value / startSize
      starCount: 5,
      valueLabelVisibility: false,
      starColor: Styles.color.ratingStar,
      starOffColor: Styles.color.ratingStarBg,
    );
  }

  Widget _buildRating() {
    final textStyle = TextStyle(
        color: Styles.color.greyWhiteText, fontSize: Styles.fontSize.s);
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(children: [
              Text('指数推荐：', style: textStyle),
              _ratingStar(info.recommendScore)
            ]),
            Row(children: [
              Text('购买推荐：', style: textStyle),
              _ratingStar(info.buyScore)
            ]),
          ],
        ),
        Row(children: [
          Text(
            '收藏推荐：',
            style: textStyle,
          ),
          _ratingStar(info.favoriteScore)
        ]),
      ],
    );
  }

  Widget _buildButton() {
    return Align(
      alignment: Alignment.center,
      child: EasyButton(
        '查看详情',
        width: 200.w,
        backgroundColor: Styles.color.primaryPink,
        borderRadius: Styles.borderRaidus.xl,
        textStyle: TextStyle(
          color: Styles.color.whiteText,
          fontSize: Styles.fontSize.sm,
          fontWeight: FontWeight.bold,
        ),
        onTap: () => onTapBtn?.call(info.collectionId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: Styles.borderRaidus.m,
      ),
      color: Styles.color.lightBgColor,
      child: Padding(
        padding: EdgeInsets.only(
          left: 15.w,
          top: 13.w,
          right: 15.w,
          bottom: 18.w,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitle(),
            SizedBox(height: 14.w),
            _buildCover(),
            SizedBox(height: 14.w),
            _buildVideoCount(),
            SizedBox(height: 8.w),
            _buildDivider(),
            SizedBox(height: 8.w),
            _buildSaleInfo(),
            SizedBox(height: 8.w),
            _buildDivider(),
            SizedBox(height: 8.w),
            _buildRating(),
            SizedBox(height: 20.w),
            _buildButton(),
          ],
        ),
      ),
    );
  }
}
