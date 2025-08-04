/*
 * @Author: wangdazhuang
 * @Date: 2024-08-29 09:05:46
 * @LastEditTime: 2024-08-29 19:15:37
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /f69_app/lib/src/views/player/views/comment_sub_cell.dart
 */
import 'package:f69_app/assets/styles.dart';
import 'package:f69_app/components/ImageView.dart';
import 'package:f69_app/model/comment/comment_model.dart';
import 'package:f69_app/utils/color.dart';
import 'package:f69_app/utils/utils.dart';
import 'package:flutter/material.dart';

class CommentSubCell extends StatefulWidget {
  final CommentModel model;
  final void Function(CommentModel) tap;
  const CommentSubCell({super.key, required this.model, required this.tap});

  @override
  State<StatefulWidget> createState() {
    return CommentSubCellState();
  }
}

class CommentSubCellState extends State<CommentSubCell> {
  _buildLogo() {
    return Container(
      height: 22,
      width: 22,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(11),
      ),
      child: ImageView(
        src: widget.model.logo,
      ),
    );
  }

  _buildRight() {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(left: 5),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.model.nickName,
              style: kTextStyle(COLOR.hexColor("#999"), fontsize: 13),
            ),
            const SizedBox(
              height: 5,
            ),
            Text(
              widget.model.content,
              style: kTextStyle(COLOR.hexColor("#fff"), fontsize: 14),
            ),
            const SizedBox(
              height: 5,
            ),
            Text(
              "${Utils.dateFmt(widget.model.createdAt, ['mm', '-', 'dd'])} 回复",
              style: kTextStyle(COLOR.hexColor("#999"), fontsize: 13),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.tap(widget.model);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLogo(),
            _buildRight(),
          ],
        ),
      ),
    );
  }
}
