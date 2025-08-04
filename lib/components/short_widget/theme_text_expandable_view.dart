import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../assets/styles.dart';
import '../../model/theme/theme_models.dart';
import '../../routes/routes.dart';
import '../../utils/enum.dart';
import '../../utils/extension.dart';
import '../easy_button.dart';

const _collapseMaxRow = 2;

class ThemeTextSliverView extends StatefulWidget {
  final List<ThemeModel> models;
  final VideoMarkType videoMark;
  final EdgeInsets? padding;

  const ThemeTextSliverView(
    this.models, {
    super.key,
    required this.videoMark,
    this.padding,
  });
  @override
  State<ThemeTextSliverView> createState() => _State();
}

class _State extends State<ThemeTextSliverView> {
  bool _isExpanded = false;

  Widget _buildOne(ThemeModel model) {
    return Container(
      width: 80.w,
      height: 32.w,
      decoration: BoxDecoration(
        color: Styles.color.whithBg.withOpacity(.1),
        borderRadius: Styles.borderRadius.all(2.w),
      ),
      alignment: Alignment.center,
      child: Text(
        model.themeName,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color: Styles.color.whiteText, fontSize: 12.w),
      ),
    ).onTap(() => Get.toTheme(model.themeId, videoMark: widget.videoMark));
  }

  Widget _buildExpandButton() {
    return EasyButton(
      _isExpanded ? '隐藏更多' : '展开查看更多',
      textStyle: TextStyle(
        color: Colors.white.withOpacity(0.8),
        fontSize: 13.w,
      ),
      onTap: () {
        setState(() {
          _isExpanded = !_isExpanded;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    var rowsData = widget.models.slices(4).toList();
    final addExpandButtonRow = rowsData.length > _collapseMaxRow;
    int itemCount = rowsData.length;
    if (addExpandButtonRow) {
      if (!_isExpanded) {
        rowsData = rowsData.sublist(0, _collapseMaxRow);
        itemCount = rowsData.length;
      }
      itemCount++;
    }
    return SliverList.separated(
      itemCount: itemCount,
      itemBuilder: (ctx, i) {
        if (addExpandButtonRow && i == itemCount - 1) {
          return _buildExpandButton();
        } else {
          return Row(
            children:
                rowsData[i].map((e) => _buildOne(e)).toList().joinWidth(6.2.w),
          );
        }
      },
      separatorBuilder: (ctx, i) => 6.verticalSpace,
    );
  }
}
