import '../../../assets/styles.dart';
import 'abstract_dialog.dart';
import '../../easy_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BaseConfirmDialog<T> extends AbstractDialog<T> {
  ///
  final String? titleText;
  final TextStyle? titleStyle;
  final Widget? titleWidget;

  ///
  final String? descText;
  final TextStyle? descStyle;
  final Widget? descWidget;

  ///
  final String? cancelText;
  final TextStyle? cancelStyle;
  final Color? cancelBgColor;
  final VoidCallback? onCancel;
  final bool autoBackOnCancel;

  ///
  final String? confirmText;
  final TextStyle? confirmStyle;
  final Color? confirmBgColor;
  final VoidCallback? onConfirm;
  final bool autoBackOnConfirm;

  BaseConfirmDialog({
    super.barrierDismissible,
    super.barrierColor,
    this.titleText,
    this.titleStyle,
    this.titleWidget,
    this.descText,
    this.descStyle,
    this.descWidget,
    this.cancelText,
    this.cancelStyle,
    this.cancelBgColor,
    this.onCancel,
    this.autoBackOnCancel = true,
    this.confirmText,
    this.confirmStyle,
    this.onConfirm,
    this.confirmBgColor,
    this.autoBackOnConfirm = true,
  }) : super(
          backgroundColor: Styles.color.dialogBg,
          borderRadius: Styles.borderRaidus.l,
        );

  Widget? _buildTitle() {
    if (titleWidget != null) {
      return titleWidget!;
    }
    if (titleText == null || titleText!.isEmpty) {
      return null;
    }
    final defaultStyle = TextStyle(
      fontSize: Styles.fontSize.m,
      color: Styles.color.blackText,
      fontWeight: FontWeight.bold,
    );
    return Text(titleText!, style: titleStyle ?? defaultStyle);
  }

  Widget? _buildDesc() {
    if (descWidget != null) {
      return descWidget!;
    }
    if (descText == null || descText!.isEmpty) {
      return null;
    }
    final defaultStyle = TextStyle(
      fontSize: Styles.fontSize.sm,
      color: Styles.color.greyBlackText,
    );
    return Text(descText!, style: descStyle ?? defaultStyle);
  }

  Widget? _buildCancel() {
    if (cancelText == null || cancelText!.isEmpty) {
      return null;
    }
    final defaultStyle = TextStyle(
      fontSize: Styles.fontSize.sm,
      color: Styles.color.blackText,
    );
    return EasyButton(
      cancelText!,
      width: 106.w,
      height: 40.w,
      textStyle: cancelStyle ?? defaultStyle,
      backgroundColor: cancelBgColor ?? Styles.color.cancelBg,
      borderRadius: Styles.borderRaidus.xxl,
      onTap: () {
        if (autoBackOnCancel) {
          Get.back();
        }
        onCancel?.call();
      },
    );
  }

  Widget? _buildConfirm() {
    if (confirmText == null || confirmText!.isEmpty) {
      return null;
    }
    final defaultStyle = TextStyle(
      fontSize: Styles.fontSize.sm,
      color: Styles.color.whiteText,
      fontWeight: FontWeight.bold,
    );
    return EasyButton(
      confirmText!,
      width: 106.w,
      height: 40.w,
      textStyle: confirmStyle ?? defaultStyle,
      backgroundColor: confirmBgColor ?? Styles.color.primaryPink,
      borderRadius: Styles.borderRaidus.xxl,
      onTap: () {
        if (autoBackOnConfirm) {
          Get.back();
        }
        onConfirm?.call();
      },
    );
  }

  @override
  Widget build() {
    final title = _buildTitle();
    final desc = _buildDesc();
    final cancel = _buildCancel();
    final confirm = _buildConfirm();
    final children = <Widget>[];
    if (title != null) {
      children.add(title);
    }
    if (desc != null) {
      children.add(SizedBox(height: 8.w));
      children.add(desc);
    }
    final rowChildren = <Widget>[];
    if (cancel != null) rowChildren.add(cancel);
    if (confirm != null) rowChildren.add(confirm);
    if (rowChildren.isNotEmpty) {
      children.add(SizedBox(height: 28.w));
      final mainAlignment = rowChildren.length == 2
          ? MainAxisAlignment.spaceBetween
          : MainAxisAlignment.center;
      children.add(
        Row(mainAxisAlignment: mainAlignment, children: rowChildren),
      );
    }

    return Container(
      width: 264.w,
      padding: EdgeInsets.only(
        left: 16.w,
        right: 16.w,
        top: 20.w,
        bottom: 20.w,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: children,
      ),
    );
  }
}
