import 'dart:async';

import 'package:f69_app/events/events.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../assets/styles.dart';
import '../../../../../components/safe_state.dart';
import '../../../../../event_bus/event_bus.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../model/comment/comment_model.dart';
import '../../../../../utils/color.dart';
import '../../../../../utils/enum.dart';
import '../../../../../utils/extension.dart';
import 'short_comment_input_dialog.dart';

class ShortCommentFakeInput extends StatefulWidget {
  final int videoId;
  final ValueCallback<CommentModel>? onSendSuccess;
  const ShortCommentFakeInput(this.videoId, {super.key, this.onSendSuccess});

  @override
  State<ShortCommentFakeInput> createState() => _ShortCommentFakeInputState();
}

class _ShortCommentFakeInputState extends SafeState<ShortCommentFakeInput> {
  bool _visible = true;
  late final StreamSubscription _sub;
  @override
  void initState() {
    super.initState();
    _sub = EventBusInst.listen<ShortCommentInputDisplayEvent>((e) {
      setState(() {
        _visible = !e.display;
      });
    });
  }

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }

  Widget _buildFakeInput() => Container(
        decoration: BoxDecoration(
          color: COLOR.white.withValues(alpha: 0.1),
          borderRadius: Styles.borderRadius.all(19.w),
        ),
        margin: EdgeInsets.only(bottom: 10.w),
        height: 38.w,
        padding: EdgeInsets.symmetric(horizontal: 13.w),
        alignment: Alignment.centerLeft,
        child: Text(
          '写下你的评论...',
          style: TextStyle(color: COLOR.color_666666, fontSize: 14.w),
        ),
      );

  Future<void> _onTap() async {
    final fake =
        await ShortCommentInputDialog.replyVideo(widget.videoId).show();
    if (fake == null) return;
    widget.onSendSuccess?.call(fake);
  }

  @override
  Widget build(BuildContext context) => Visibility(
        visible: _visible,
        child: Container(
          padding: EdgeInsets.only(top: 8.w),
          child: SafeArea(
            top: false,
            child: Row(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child: _buildFakeInput()),
                12.horizontalSpace,
                Image.asset(
                  AppImagePath.short_send_comment,
                  width: 30.w,
                  height: 30.w,
                ),
              ],
            ).baseMarginHorizontal.onTap(_onTap),
          ),
        ),
      );
}
