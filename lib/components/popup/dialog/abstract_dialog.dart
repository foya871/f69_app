import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../abstract_popup.dart';

abstract class AbstractDialog<T> extends AbstractPopup {
  final bool barrierDismissible;
  final Color? barrierColor;
  final Color? backgroundColor;
  final BorderRadius borderRadius;

  AbstractDialog(
      {this.barrierDismissible = true,
      this.barrierColor,
      this.backgroundColor,
      this.borderRadius = BorderRadius.zero});

  @override
  Future<T?> show() {
    final container = AlertDialog(
      backgroundColor: backgroundColor,
      contentPadding: EdgeInsets.zero,
      buttonPadding: EdgeInsets.zero,
      titlePadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: borderRadius),
      content: build(),
    );
    return Get.dialog(
      container,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor,
    );
  }
}
