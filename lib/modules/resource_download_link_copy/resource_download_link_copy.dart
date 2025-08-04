import 'package:f69_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

class ResourceDownloadLinkCopyView extends ConsumerStatefulWidget {
  final String link;

  final String tag;

  const ResourceDownloadLinkCopyView(
      {super.key, required this.link, required this.tag});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ResourceDownloadLinkCopyViewState();
}

class _ResourceDownloadLinkCopyViewState
    extends ConsumerState<ResourceDownloadLinkCopyView> {
  Widget _buildCancelButton(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.all(Radius.circular(28.5.w)),
      child: GestureDetector(
        onTap: () {
          SmartDialog.dismiss(tag: widget.tag);
        },
        child: Container(
          width: 120.w,
          padding: EdgeInsets.symmetric(vertical: 7.w),
          color: COLOR.hexColor('#e6e6e6'),
          child: Center(
            child: Text(
              '取消',
              style: TextStyle(
                color: COLOR.hexColor('#333333'),
                fontSize: 15.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCopyButton(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.all(Radius.circular(28.5.w)),
      child: GestureDetector(
        onTap: () {
          Clipboard.setData(ClipboardData(text: widget.link));
          SmartDialog.showToast('复制成功', alignment: Alignment.center);
          SmartDialog.dismiss(tag: widget.tag);
        },
        child: Container(
          width: 120.w,
          padding: EdgeInsets.symmetric(vertical: 7.w),
          color: COLOR.hexColor('#eb29c6'),
          child: Center(
            child: Text(
              '复制链接',
              style: TextStyle(
                color: COLOR.hexColor('#ffffff'),
                fontSize: 15.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.all(Radius.circular(8)),
      child: Container(
        width: 300.w,
        height: 200.w,
        color: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 20.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Center(
              child: Text(
                '资源下载链接',
                style: TextStyle(
                  color: COLOR.hexColor('#333333'),
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Center(
              child: Text(
                widget.link,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: COLOR.hexColor('#828282'),
                  fontSize: 13.sp,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildCancelButton(context),
                _buildCopyButton(context),
              ],
            )
          ],
        ),
      ),
    );
  }
}
