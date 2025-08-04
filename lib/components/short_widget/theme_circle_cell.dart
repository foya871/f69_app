import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../assets/styles.dart';
import '../../model/theme/theme_models.dart';
import '../../utils/extension.dart';
import '../circle_image.dart';

class ThemeCircleCell extends StatelessWidget {
  final ThemeModel model;
  final double width;
  final double spacing; // 图片和name的距离
  final bool? selected;
  final VoidCallback? onTap;

  ThemeCircleCell.normal({super.key, required this.model, this.onTap})
      : width = 50.w,
        spacing = 6.w,
        selected = null;

  ThemeCircleCell.selectable(
      {super.key, required this.model, required this.selected, this.onTap})
      : width = 56.w,
        spacing = 6.w;

  Widget _buildImage() => CircleImage(
        url: model.coverImg,
        size: width,
        borderColor: selected == true ? Styles.color.primaryPink : null,
        borderSize: selected == true ? 2.w : null,
      );
  Widget _buildName() => Text(
        model.themeName,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: selected == true
              ? Styles.color.primaryPink
              : Styles.color.whiteText,
          fontSize: Styles.fontSize.s,
        ),
      );

  Widget _buildBody() => SizedBox(
        width: width,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildImage(),
            SizedBox(height: spacing),
            _buildName(),
          ],
        ),
      ).onTap(onTap);

  @override
  Widget build(BuildContext context) => _buildBody();
}
